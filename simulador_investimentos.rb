# simulador_investimentos.rb

def calcular_juros_compostos(valor_inicial, aporte_mensal, taxa_juros, meses)
  montante = valor_inicial
  historico = []

  meses.times do |mes|
    montante *= (1 + taxa_juros / 100.0)
    montante += aporte_mensal if mes < meses - 1
    historico << {
      mes: mes + 1,
      montante: montante.round(2)
    }
  end

  historico
end

def exibir_tabela(historico)
  puts "\nResultado da Simulação:"
  puts "-" * 35
  puts "| Mês | Montante acumulado (R$) |"
  puts "-" * 35
  historico.each do |registro|
    puts "| #{registro[:mes].to_s.rjust(3)} | #{format('%.2f', registro[:montante]).rjust(22)} |"
  end
  puts "-" * 35
end

def iniciar_simulacao
  puts "Simulador de Investimentos com Juros Compostos"

  print "Digite o valor inicial (R$): "
  valor_inicial = gets.chomp.gsub(",", ".").to_f

  print "Digite o valor do aporte mensal (R$): "
  aporte_mensal = gets.chomp.gsub(",", ".").to_f

  print "Digite a taxa de juros mensal (%): "
  taxa_juros = gets.chomp.gsub(",", ".").to_f

  print "Digite o período do investimento (meses): "
  meses = gets.chomp.to_i

  puts "\nCalculando..."
  historico = calcular_juros_compostos(valor_inicial, aporte_mensal, taxa_juros, meses)

  exibir_tabela(historico)
end

# Execução do programa
iniciar_simulacao
