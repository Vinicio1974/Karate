
Feature: Consultar mascota por ID

  Background:
    * url karate.properties.baseUrl
    * def petData = read('../data/petData.json')

  Scenario: Buscar mascota por ID
    Given path 'pet', petData[0].id
    When method get
    Then status 200
    And match response.id == petData[0].id
