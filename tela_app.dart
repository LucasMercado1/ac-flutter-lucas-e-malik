import 'package:flutter/material.dart';
import 'botoes.dart';
 
class TelaLocadora extends StatefulWidget {
  const TelaLocadora({super.key});
 
  @override
  State<TelaLocadora> createState() => _TelaLocadoraState();
}
 
class _TelaLocadoraState extends State<TelaLocadora> {
  bool motoristaAdicional = false;
  bool seguroCompleto = false;
  bool temGps = false;
  double dias = 1;
  String veiculo = "Economico";
 
  double valorBruto = 0;
  double valorDesconto = 0;
  double valorFinal = 0;
  String categoriaCliente = "";
 
  void alterarMotorista(bool v) {
    setState(() {
      motoristaAdicional = v;
    });
  }
 
  void alterarSeguro(bool v) {
    setState(() {
      seguroCompleto = v;
    });
  }
 
  void alterarGps(bool v) {
    setState(() {
      temGps = v;
    });
  }
 
  void alterarDias(double v) {
    setState(() {
      dias = v;
    });
  }
 
  void alterarVeiculo(String v) {
    setState(() {
      veiculo = v;
    });
  }
 
  void calcularTotal() {
    double valorDiario = 0;
    if (veiculo == "Economico") valorDiario = 120;
    if (veiculo == "SUV") valorDiario = 180;
    if (veiculo == "Luxo") valorDiario = 300;
 
    if (seguroCompleto) valorDiario = valorDiario + 40;
    if (temGps) valorDiario = valorDiario + 15;
 
    double calculoBruto = valorDiario * dias.toInt();
    if (motoristaAdicional) calculoBruto = calculoBruto + 100;
 
    double calculoDesconto = 0;
    if (dias >= 15) {
      calculoDesconto = calculoBruto * 0.10;
    } else if (dias >= 7) {
      calculoDesconto = calculoBruto * 0.05;
    }
 
    setState(() {
      valorBruto = calculoBruto;
      valorDesconto = calculoDesconto;
      valorFinal = calculoBruto - calculoDesconto;
    });
  }
 
  void finalizarReserva() {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: Text("Resumo da Reserva"),
          content: Text("Total: R\$ ${valorFinal.toStringAsFixed(2)}"),
        );
      },
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Locadora de Carros'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Escolha do Veículo"),
            SizedBox(height: 10),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: "Economico", label: Text("Econômico")),
                ButtonSegment(value: "SUV", label: Text("SUV")),
                ButtonSegment(value: "Luxo", label: Text("Luxo")),
              ],
              selected: {veiculo},
              onSelectionChanged: (novaSelecao) {
                alterarVeiculo(novaSelecao.first);
              },
            ),
            SizedBox(height: 20),
            Text("Seguro Completo (+ R\$ 40/dia)"),
            Checkbox(
                value: seguroCompleto,
                onChanged: (valor) {
                  alterarSeguro(valor!);
                }),
            SizedBox(height: 10),
            Text("GPS (+ R\$ 15/dia)"),
            Checkbox(
                value: temGps,
                onChanged: (valor) {
                  alterarGps(valor!);
                }),
            SizedBox(height: 10),
            Text("Motorista Adicional (Taxa R\$ 100)"),
            Switch(
                value: motoristaAdicional,
                onChanged: (valor) {
                  alterarMotorista(valor);
                }),
            SizedBox(height: 20),
            Text("Quantidade de Dias: ${dias.toInt()}"),
            Slider(
              min: 1,
              max: 30,
              divisions: 29,
              value: dias,
              onChanged: (novoValor) {
                alterarDias(novoValor);
              },
            ),
            SizedBox(height: 20),
            botaoCalcular(calcularTotal),
            SizedBox(height: 20),
            Text("Resumo da Locação:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Veículo escolhido: $veiculo"),
            Text("Quantidade de dias: ${dias.toInt()}"),
            Text("Valor final: R\$ ${valorFinal.toStringAsFixed(2)}"),
            SizedBox(height: 30),
            botaoFinalizar(finalizarReserva),
          ],
        ),
      ),
    );
  }
}