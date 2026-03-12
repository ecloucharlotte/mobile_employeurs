// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/employeurs.dart';

class ApiService {
  // Remplace par l'IP de ton PC (ipconfig pour trouver)
  static const String baseUrl = 'http://localhost:8000/api/v1';
  
  // Récupérer tous les employés
  static Future<List<Employee>> getEmployees() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/employees'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> data = jsonData['data'];
        
        return data.map((empJson) {
          final employee = Employee.fromJson(empJson);
          // Ajouter l'URL complète de la photo
          if (employee.photo != null) {
            employee.photoUrl = 'http://localhost:8000/storage/${employee.photo}';
          }
          return employee;
        }).toList();
      }
      throw Exception('Erreur chargement');
    } catch (e) {
      throw Exception('Erreur réseau: $e');
    }
  }

  // Récupérer un employé par ID
  static Future<Employee> getEmployee(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/employees/$id'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final employee = Employee.fromJson(jsonData['data']);
        
        if (employee.photo != null) {
          employee.photoUrl = 'http://localhost:8000/storage/${employee.photo}';
        }
        return employee;
      }
      throw Exception('Employé non trouvé');
    } catch (e) {
      throw Exception('Erreur réseau: $e');
    }
  }

  // Rechercher des employés
  static Future<List<Employee>> searchEmployees(String term) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/employees/search/$term'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> data = jsonData['data'];
        
        return data.map((empJson) {
          final employee = Employee.fromJson(empJson);
          if (employee.photo != null) {
            employee.photoUrl = 'http://localhost:8000/storage/${employee.photo}';
          }
          return employee;
        }).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Erreur recherche: $e');
    }
  }
}