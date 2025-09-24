
Instrucciones para ejecutar el proyecto PetStore API:

1. Clonar el repositorio
   git clone <repo_url>

2. Requisitos:
   - Java 11
   - Maven 3.9+
   - Karate 1.4+

3. Ejecutar pruebas:
   - Desde línea de comandos:
     mvn test -Dkarate.options="--tags @regression"

4. Reportes:
   - Se generan automáticamente en target/karate-reports

5. Datos:
   - Los datos de mascotas se encuentran en data/petData.json
