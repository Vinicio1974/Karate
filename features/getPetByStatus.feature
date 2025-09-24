
Feature: Consultar mascota por estatus

  Background:
    * url karate.properties.baseUrl

  Scenario: Buscar mascotas con estatus 'sold'
    Given path 'pet', 'findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response[*].status contains 'sold'
