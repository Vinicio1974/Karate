
Feature: Añadir mascotas a PetStore

  Background:
    * url karate.properties.baseUrl
    * def petData = read('../data/petData.json')

  Scenario: Agregar una mascota
    Given path 'pet'
    And request petData[0]
    When method post
    Then status 200
    And match response.id == petData[0].id
    And match response.name == petData[0].name
    And match response.status == petData[0].status
