from bs4 import BeautifulSoup
from pathlib import Path
import pandas as pd
import ollama
import os
import re
from decimal import Decimal, InvalidOperation

def prepare_html_texts():
    script_dir = Path(__file__).parent.resolve()
    project_root = script_dir.parent.resolve()

    # data dentro del root: d:\Code\llama\data
    route = project_root.joinpath('data').resolve()

    # carpeta de salida dentro de data
    processed_dir = route.joinpath('processed_htmls')
    processed_dir.mkdir(parents=True, exist_ok=True)

    # comprobaciones rápidas de depuración
    print(f"Project root: {project_root}")
    print(f"Data route: {route} (exists={route.exists()})")
    if not route.exists():
        print("La carpeta 'data' no existe. Coloca tus .html en:", route)
    # buscar recursivamente y aceptar .html/.htm en cualquier mayúsc/minúsc
    html_files = sorted([p for p in route.rglob('*') if p.is_file() and p.suffix.lower() in ('.html', '.htm')])

    print(f"Archivos HTML encontrados: {len(html_files)}")
    if len(html_files) and len(html_files) < 20:
        for p in html_files:
            print(" -", p.relative_to(project_root))

    for path in html_files:
        with path.open('r', encoding='utf-8', errors='ignore') as f:
            html = f.read()
        soup = BeautifulSoup(html, 'html.parser')

        # Obtener TODO el texto del documento (head + body + scripts, etc.), sin tags
        full_text = soup.get_text(separator='\n', strip=True)

        # (opcional) también obtener body por separado si lo necesitás
        if soup.body:
            body_text = soup.body.get_text(separator='\n', strip=True)
        else:
            body_text = ''

        # Guardar el texto completo (no solo el body)
        out_path = processed_dir.joinpath(path.stem + '.txt')
        out_path.write_text(full_text, encoding='utf-8')

    print(f"Procesados {len(html_files)} archivos. Guardados en: {processed_dir}")

def load_html_files(folder_path, stop_word = None):
    folder_path = folder_path
    file_list = []
    for filename in os.listdir(folder_path):
        if filename.endswith('.txt'):  
            file_path = os.path.join(folder_path, filename)
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
                if stop_word:
                    content = re.split(stop_word, content, maxsplit=1)[0].strip()
                file_list.append(content)
    print(f"Loaded {len(file_list)} files from {folder_path}")
    return file_list


def get_names(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae el Nombre del Producto y preséntalo.
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL.
    Solo responde con el Nombre.
    Solo hay un producto por página del que tenes que sacar el nombre, el producto que me interesa es el primero que aparece en el texto, solo el primero
    '''}])
    return response['message']['content']

def get_price(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae el Precio del producto y preséntalo.
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL
    Solo responde con el PRECIO.
    Solo hay un producto por página del que tenes que sacar el precio. El precio que me interesa es el primero que aparece en el texto, solo el primero.
    El precio debe ser el original, no tiene un titulo adelante como precio sin impuestos nacionales o precio regular.
    '''}])
    return response['message']['content']

def get_ecomerce(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae el Nombre de la tienda o ecomerce y preséntalo.
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL.
    Solo responde con el Nombre de la tienda o ecomerce.
    Solo hay un ecomerce por página del que tenes que sacar el nombre, el ecomerce que me interesa es el primero que aparece en el texto, solo el primero
    Los ecomerces posibles son: Disco, Jumbo, DIA
    NINGUN OTRO.'''}])
    return response['message']['content']
def get_brand(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae la Marca del Producto y preséntalo.
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL.
    Solo responde con la Marca.
    Solo hay una marca por página del que tenes que sacar la marca, la marca que me interesa es la primera que aparece en el texto, solo la primera
    La unica marca posible es: Downy
    '''}])
    return response['message']['content']
def delete_prices(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es eliminar cualquier precio del texto proporcionado, manteniendo el resto del contenido intacto.'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:}}
    {txt}
    Elimina todos los precios que no sean precios normales del texto.
    EJEMPLOS DE PRECIOS A ELIMINAR: precios sin impuestos, precios por cantidad, etc.
    TU RESPUESTA DEBE INCLUIR EL TEXTO COMPLETO SIN PRECIOS.
    '''}]) 
    return response['message']['content']
def get_ean(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es eliminar cualquier precio del texto proporcionado, manteniendo el resto del contenido intacto.'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:}}
    {txt}
    Extrae el EAN del producto.
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL
    Solo responde con el EAN.
    Hay un solo EAN por página.
    el EAN es un codigo de barras de 13 dígitos que identifica de manera única un producto.
    no devuelvas un numero de mas ni menos que 13 dígitos.
    Puede no haber ean en el texto, en ese caso devuelve N/A
    '''}]) 
    return response['message']['content']
def if_prom(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es responder True o False'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico: y defini si este producto cuenta con una promocion o no. Si hay promocion responde con True, si no responde con False. Tu respuesta no debe contener nada aparte de True o False. 
    {txt}
    las promociones se muestran de la siguiente manera: 
    Llevando 2
    $PRECIO
    c/u
    2do al x%
    si aparece algo asi significa que hay promocion
    '''}]) 
    return response['message']['content']
def parse_price(value, return_type=float, default=None):
    """
    Convierte un string con un precio a número, tolerando casi cualquier formato.
    Ejemplos válidos:
        '"price","$13.800"', '$1.234,56', '€ 2,499.00', '1 234,56', '(1.234,34)', 'USD -5,500.00'

    Siempre devuelve:
        - float o Decimal (según return_type)
        - `default` (por defecto None) si no puede obtener ningún número.

    No lanza excepción.
    """

    if value is None:
        return default

    s = str(value).strip()
    if s == "":
        return default

   
    match = re.search(r'[-\u2212(]?\s*[\d.,\s]+', s)
    if not match:
        return default
    s = match.group(0)


    negative = '(' in s or re.search(r'[-\u2212]', s)


    s = re.sub(r'[^\d.,]', '', s)

    if not s:
        return default


    last_dot = s.rfind('.')
    last_comma = s.rfind(',')
    decimal_sep = None
    thousand_sep = None

    if last_dot != -1 and last_comma != -1:
        decimal_sep = '.' if last_dot > last_comma else ','
        thousand_sep = ',' if decimal_sep == '.' else '.'
    elif last_dot != -1:
        right = len(s) - last_dot - 1
        if right == 2:
            decimal_sep = '.'
        elif right == 3:
            thousand_sep = '.'
    elif last_comma != -1:
        right = len(s) - last_comma - 1
        if right == 2:
            decimal_sep = ','
        elif right == 3:
            thousand_sep = ','


    if thousand_sep:
        s = s.replace(thousand_sep, '')

    if decimal_sep:
        s = s.replace(decimal_sep, '.')
    else:

        s = re.sub(r'[^\d]', '', s)


    if s.count('.') > 1:
        parts = s.split('.')
        s = ''.join(parts[:-1]) + '.' + parts[-1]


    try:
        val = Decimal(s)
    except (InvalidOperation, ValueError):
        return default

    if negative:
        val = -val


    if return_type is float:
        return float(val)
    elif return_type is Decimal:
        return val
    else:
        try:
            return return_type(val)
        except Exception:
            return float(val)
        
def tryout():
    response = ollama.chat(model="llama3", messages=[{"role":"user" ,"content": 'Hola!'},{'role': 'user', 'content': 'Chau!'}])
    return response

def get_prices(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae TODOS LOS PRECIOS del archivo y presentalos separados usando /. SOLO HAY DOS PRECIOS QUE DEBES EXTRAER
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL
    Solo responde con la lista de precios.
    '''}])
    return response['message']['content']
import re

def slice(text, stop_word):
    return re.split(stop_word, text, maxsplit=1)[0].strip()
def get_prom(txt):
    response = ollama.chat(model="llama3", messages=[{"role":"system", 'content': 'Tu tarea es extraer información clave del producto principal en formato CSV:'},{"role": "user", "content": f'''Analiza el siguiente contenido de un producto extraído de una página web de comercio electrónico:
    {txt}
    Extrae la promocion del producto en este texto que se puede presentar de las siguientes maneras:
    Si hay un descuento en la segunda unidad devolve "2do al x%"
    la promocion puede estar ubicada en mas de una linea
    Si hay una promocion de llevar mas unidades devolve "Llevando n"
    Responde solo con la promocion, si no hay promocion responde N/A
    TU RESPUESTA NO DEBE INCLUIR NINGUN TEXTO ADICIONAL
    
    '''}])
    return response['message']['content']