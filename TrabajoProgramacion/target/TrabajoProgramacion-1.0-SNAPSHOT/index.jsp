<%@page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Web Identificador y calculadora de Figuras geometricas Realizado por anthomy hermoso</title>
        <style>
            body{
                font-family: Arial, Helvetica, sans-serif;
                background-color: #ccffff;
                margin: 0;
                padding: 30px;
                color: #666666
            }
            .contenedor{
                max-width: 540px;
                margin: 0 auto;
                background: #ffffff;
                    padding: 25px 30px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            }
            h1{
                font-size: 20px;
                margin-top: 0;
                color: #0000ff
            }
            .instrucciones{
                font-size: 14px;
                color: #999999;
                background: #ccccff;
                    padding: 12px;
                    border-radius: 6px;
                    margin-bottom: 20px;
                    line-height: 1.5;
            }
            .campo{
                margin-bottom: 14px;
            }
            label {
                display:block;
                font-weight: bold;
                margin-bottom: 5px;
                font-size: 14px;
            }
            input[type="number"]{
                width: 100%;
                padding: 9px 10px;
                font-size: 14px;
                border: 1px solid #ccccff;
                    border-radius: 5px;
                    box-sizing: border-box;
            }
            .botones{
                display: flex;
                gap: 10px;
                margin-top: 20px;
            }
            button, input[type="reset"]{
                flex: 1;
                padding: 10px;
                font-size: 14px;
                font-weight: bold;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }
            button{
                background-color: #0000cc;
                    color:#fff;
            }
            button:hover{
                background-color: #0000ff
            }
            input[type="reset"]{
                background-color: #cccccc;
                    color: #1e293b;
            }
            input[type="reset"]:hover{
                background-color: #cccccc
            }
            </style>
    </head>
    <body>
        <div class="contenedor">
            <h1>Web Identificador y calculadora de Figuras geometricas Realizado por anthomy hermoso</h1>
            <div class="instrucciones">
                Ingrese hasta <strong>4 valores numericos positivos</strong> en cualquiera de los campos:
                <ul>
                    <li><strong>1 valor:</strong> circulo (se toma como radio).</li>
                    <li><strong>3 valores:</strong> triangulo (lado a,b y c).</li>
                    <li><strong>4 valores:</strong> cuadrado (4 iguales) o Rectangulo (2 pares iguales).</li>
                </ul>
            </div>
            <form action="FigurasGeometricas.jsp" method="post">
                <div class="campo">
                    <label for ="v1">valor 1:</label>
                    <input type="number" id="v1" name="v1" step="any">
                </div>
                  <div class="campo">
                    <label for ="v2">valor 2:</label>
                    <input type="number" id="v2" name="v2" step="any">
                  </div>
                    <div class="campo">
                    <label for ="v3">valor 3:</label>
                    <input type="number" id="v3" name="v3" step="any">
                    </div>
                    <div class="campo">
                    <label for ="v4">valor 4:</label>
                    <input type="number" id="v4" name="v4" step="any">
                    </div>
                <div class="botones">
                    <button type="sumit">Analizar Figura</button>
                    <input type="reset" value="Limpiar campos">
                </div>
            </form>
        </div>
    </body>
</html>
                
                