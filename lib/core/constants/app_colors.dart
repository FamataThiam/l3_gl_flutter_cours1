import 'dart:ui';
import 'package:flutter/material.dart';
class AppColors {
  AppColors._(); //Constructeur privée pour empécher l'instanciation

//===============Couleurs principales============

 //
/*
Le format hexadecimal se decompose ainsi:
 0x=prefixe hexadecimal en dart
 -FF=opacité
 - 0293ED=Code couleur RGB(rouge - vert - bleu)
 */
  static const Color primary=Color(0xFF0293ED);
  static const Color primaryLight=Color(0xFF85C5EE);
  static const Color primaryDark=Color(0xFF024671);
//===============Couleurs secondaires============

  static const Color secondary=Color(0xFF8DFF6D);
  static const Color secondaryLight=Color(0xFF6ABD48);
  static const Color secondaryDark=Color(0xFF217102);
  static const Color white=Color(0xFFFFFFFF);
//===============Couleurs neutres============

  static const Color background=Color(0xFF98AFBA);

//=Fond des cartes et surfaces

  static const Color surface=Color(0xFFFFFFFF);

  /// texte principale
  static const Color textPrimary=Color(0xFF263B4D);
  /// texte secondaire
  static const Color textSecondary=Color(0xFF5C96C2);

  ///texte desactive
  static const Color textDisable=Color(0xFF919194);

  /// Bordure et séparateur
  static const Color border=Color(0xFFCECECE);

//===============Couleurs effect============
 ///Success - vert
  static const Color success=Color(0xFF22C55E);
  static const Color successLight=Color(0xFFC8FFDB);

  /// Erreur -Rouge
  static const Color error=Color(0xFFE90000);
  static const Color errorLight=Color(0xFFFBADED);


  /// Avertissement - orange
  static const Color warning=Color(0xFFD54F04);
  static const Color warningLight=Color(0xFFF7A071);

  ///Information - Bleu
  static const Color info=Color(0xFF3B82F6);
  static const Color infoLight=Color(0xFF7EAAF1);

  // ===================Couleurs des priorites==============

  static const Color priorityLow=Color(0xFF22C55E);

  static const Color priorityMedium=Color(0xFFF59E0B);

  static const Color priorityHigh=Color(0xFFEF4444);


  // =============Couleurs des status=========================

  static const Color statusTodo=Color(0xFF647488);
  static const Color statusInProgress=Color(0xFF3B82F6);
  static const Color statusDone=Color(0xFF22C55E);
}