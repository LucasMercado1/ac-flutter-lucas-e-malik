import 'package:flutter/material.dart';
 
Widget botaoCalcular(VoidCallback acao) {
  return Center(
    child: ElevatedButton.icon(
      onPressed: acao,
      icon: Icon(Icons.calculate),
      label: Text('Calcular Resumo'),
    ),
  );
}
 
Widget botaoFinalizar(VoidCallback acao) {
  return Center(
    child: ElevatedButton.icon(
      onPressed: acao,
      icon: Icon(Icons.check),
      label: Text('Finalizar Reserva'),
    ),
  );
}
 