// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mobile_employeurs/models/employeurs.dart';


class DetailScreen extends StatelessWidget {
  final Employee employee;

  const DetailScreen({Key? key, required this.employee}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar avec image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(employee.fullName),
              background: employee.photoUrl != null
                  ? Image.network(
                      employee.photoUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.blue,
                          child: Center(
                            child: Text(
                              employee.initials,
                              style: TextStyle(
                                fontSize: 80,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.blue,
                      child: Center(
                        child: Text(
                          employee.initials,
                          style: TextStyle(
                            fontSize: 80,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          
          // Contenu
          SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildInfoCard(
                  'Informations personnelles',
                  [
                    _buildInfoRow(Icons.email, 'Email', employee.email),
                    _buildInfoRow(Icons.phone, 'Téléphone',
                        employee.telephone ?? 'Non renseigné'),
                  ],
                ),
                SizedBox(height: 16),
                _buildInfoCard(
                  'Informations professionnelles',
                  [
                    _buildInfoRow(Icons.work, 'Poste',
                        employee.poste ?? 'Non renseigné'),
                    if (employee.dateEmbauche != null)
                      _buildInfoRow(Icons.calendar_today, "Date d'embauche",
                          DateFormat('dd/MM/yyyy').format(
                            DateTime.parse(employee.dateEmbauche!),
                          )),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}