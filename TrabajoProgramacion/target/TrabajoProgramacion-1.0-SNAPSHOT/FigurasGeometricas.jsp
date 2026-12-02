<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Arrays" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado del Análisis Geométrico</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 30px;
            color: #222;
        }
        .contenedor {
            max-width: 580px;
            margin: 0 auto;
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        h1 {
            font-size: 20px;
            margin-top: 0;
            color: #1b365d;
        }
        .resultado-box {
            background: #f8fafc;
            border-left: 4px solid #1b365d;
            padding: 15px;
            margin: 18px 0;
            border-radius: 4px;
        }
        .error-box {
            background: #fef2f2;
            border-left: 4px solid #dc2626;
            color: #991b1b;
            padding: 15px;
            margin: 18px 0;
            border-radius: 4px;
        }
        p {
            margin: 8px 0;
            line-height: 1.5;
        }
        .btn-volver {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 16px;
            background-color: #1b365d;
            color: #ffffff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            font-size: 14px;
        }
        .btn-volver:hover {
            background-color: #122542;
        }
    </style>
</head>
<body>
<div class="contenedor">
    <h1>Resultado del Análisis</h1>

    <%
        final double EPS = 1e-9;
        String[] nombresCampos = {"v1", "v2", "v3", "v4"};
        List<Double> valores = new ArrayList<>();
        String mensajeError = null;
        for (String campo : nombresCampos) {
            String raw = request.getParameter(campo);
            if (raw != null && !raw.trim().isEmpty()) {
                try {
                    double num = Double.parseDouble(raw.trim().replace(',', '.'));
                    if (Double.isNaN(num) || Double.isInfinite(num) || num <= 0) {
                        mensajeError = "Todos los valores numéricos ingresados deben ser mayores que cero (0).";
                        break;
                    }
                    valores.add(num);
                } catch (NumberFormatException ex) {
                    mensajeError = "Se detectó un valor no numérico inválido en el campo '" + campo + "'.";
                    break;
                }
            }
        }
        if (mensajeError != null) {
    %>
        <div class="error-box">
            <strong>Error en los datos:</strong> <%= mensajeError %>
        </div>
    <%
        } else if (valores.size() == 1) {
            double radio = valores.get(0);
            double diametro = 2.0 * radio;
            double circunferencia = 2.0 * Math.PI * radio;
            double area = Math.PI * Math.pow(radio, 2);
    %>
        <div class="resultado-box">
            <p><strong>Figura identificada:</strong> Círculo</p>
            <p><strong>Radio:</strong> <%= String.format("%.4f", radio) %></p>
            <p><strong>Diámetro:</strong> <%= String.format("%.4f", diametro) %></p>
            <p><strong>Circunferencia:</strong> <%= String.format("%.4f", circunferencia) %></p>
            <p><strong>Área:</strong> <%= String.format("%.4f", area) %></p>
        </div>
    <%
        } else if (valores.size() == 3) {
            double a = valores.get(0);
            double b = valores.get(1);
            double c = valores.get(2);
            boolean esTrianguloValido = (a + b > c + EPS) && (a + c > b + EPS) && (b + c > a + EPS);
            if (!esTrianguloValido) {
    %>
        <div class="error-box">
            <strong>Figura no válida:</strong> Los valores ingresados (<%= a %>, <%= b %>, <%= c %>) no cumplen la desigualdad triangular (la suma de dos lados debe ser mayor que el tercer lado).
        </div>
    <%
            } else {
                boolean abIgual = Math.abs(a - b) <= EPS;
                boolean bcIgual = Math.abs(b - c) <= EPS;
                boolean acIgual = Math.abs(a - c) <= EPS;
                String tipoTriangulo;
                if (abIgual && bcIgual) {
                    tipoTriangulo = "Equilátero (todos los lados son iguales)";
                } else if (abIgual || bcIgual || acIgual) {
                    tipoTriangulo = "Isósceles (dos lados son iguales)";
                } else {
                    tipoTriangulo = "Escaleno (todos los lados son diferentes)";
                }
                double s = (a + b + c) / 2.0;
                double areaTriangulo = Math.sqrt(Math.max(0.0, s * (s - a) * (s - b) * (s - c)));
    %>
        <div class="resultado-box">
            <p><strong>Figura identificada:</strong> Triángulo</p>
            <p><strong>Clasificación:</strong> <%= tipoTriangulo %></p>
            <p><strong>Lados ingresados:</strong> a = <%= a %>, b = <%= b %>, c = <%= c %></p>
            <p><strong>Semiperímetro (s):</strong> <%= String.format("%.4f", s) %></p>
            <p><strong>Área (Fórmula de Herón):</strong> <%= String.format("%.4f", areaTriangulo) %></p>
        </div>
    <%
            }
        } else if (valores.size() == 4) {
            double[] lados = new double[]{valores.get(0), valores.get(1), valores.get(2), valores.get(3)};
            Arrays.sort(lados); 
            boolean todosIguales = (Math.abs(lados[0] - lados[1]) <= EPS) &&
                                   (Math.abs(lados[1] - lados[2]) <= EPS) &&
                                   (Math.abs(lados[2] - lados[3]) <= EPS);
            boolean dosParesIguales = (Math.abs(lados[0] - lados[1]) <= EPS) &&
                                      (Math.abs(lados[2] - lados[3]) <= EPS) &&
                                      (Math.abs(lados[0] - lados[2]) > EPS);
            if (todosIguales) {
                double lado = lados[0];
                double perimetroCuadrado = 4.0 * lado;
                double areaCuadrado = Math.pow(lado, 2);
    %>
        <div class="resultado-box">
            <p><strong>Figura identificada:</strong> Cuadrado</p>
            <p><strong>Lado:</strong> <%= String.format("%.4f", lado) %></p>
            <p><strong>Perímetro:</strong> <%= String.format("%.4f", perimetroCuadrado) %></p>
            <p><strong>Área:</strong> <%= String.format("%.4f", areaCuadrado) %></p>
        </div>
    <%
            } else if (dosParesIguales) {
                double altura = lados[0];
                double base = lados[2];
                double perimetroRectangulo = 2.0 * (base + altura);
                double areaRectangulo = base * altura;
    %>
        <div class="resultado-box">
            <p><strong>Figura identificada:</strong> Rectángulo</p>
            <p><strong>Base:</strong> <%= String.format("%.4f", base) %></p>
            <p><strong>Altura:</strong> <%= String.format("%.4f", altura) %></p>
            <p><strong>Perímetro:</strong> <%= String.format("%.4f", perimetroRectangulo) %></p>
            <p><strong>Área:</strong> <%= String.format("%.4f", areaRectangulo) %></p>
        </div>
    <%
            } else {
    %>
        <div class="error-box">
            <strong>Figura no identificada:</strong> Se ingresaron 4 valores, pero no corresponden a un cuadrado (4 lados iguales) ni a un rectángulo (2 pares de lados iguales).
        </div>
    <%
            }
        } else {
    %>
        <div class="error-box">
            <strong>Cantidad de valores no válida:</strong> Ingresaste <%= valores.size() %> valor(es). Se requiere 1 valor para un círculo, 3 valores para un triángulo o 4 valores para un cuadrado o rectángulo.
        </div>
    <%
        }
    %>
    <a class="btn-volver" href="index.jsp">Volver al Formulario</a>
</div>
</body>
</html>
