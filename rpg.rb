require "io/console"

nombre = ""
vida = 100
bichovida = 50
puntos = 0
armas = {"Espada" => 20, "Arco" => 15, "Bomba" => 30, "Cuchillo" => 25}
inventario = ["Espada"]

pool = ["Arco","Bomba","Cuchillo"]
nombres = ["Cucaracha", "Araña", "Mosquito", "Gusano"]

loop do
	puts "Escribe tu nombre: "
	print "> "
	nombre = gets.chomp
	print "Tu nombre es #{nombre}, correcto? [SI/NO]: "
	break if gets.chomp.upcase == "SI"
end
loop do
	break if vida <= 0
	system("cls") || system("clear")
	puts "#{nombre} | #{vida} / 100 HP"
	puts "Inventario: "
	if inventario
		puts inventario.join(" ")
	else
		puts "No tienes nada en el inventario."
	end
	puts "\n"
	if rand(1..6) <= 3
		puts "Sigues avanzando por la mazmorra ..."
		puts "Presionar Enter para continuar ..."
		gets
	else
		bichovida = rand(15..100)
		totalbicho = bichovida
		bichonombre = nombres.sample
		huida = false
		until bichovida <= 0 || vida <= 0 ## Logica de combate
			system("cls") || system("clear")
			puts "#{nombre} | #{vida} / 100 HP"
			puts "#{bichonombre} | #{bichovida} / #{totalbicho} HP"
			puts "-" * 20
			puts "Inventario: "
			if inventario
				puts inventario.join(" ")
			else
				puts "No tienes nada en el inventario."
			end
			puts "-" * 20
			arma = "Espada"
			puts "> Atacar/Huir, que decides hacer?"
			armaselec = ""
			case gets.chomp.downcase
				when "atacar"
				bruh = armas.dup
				bruh.delete("Espada")
					if bruh.keys.any? {|g| inventario.include?(g)}
						loop do
							print "> Atacar con que arma?: "
							armaselec = gets.chomp.capitalize!
							break if inventario.include?(armaselec)
						end
						arma = armaselec
					else
						arma = inventario[0]
					end
					
					puts "> Decides atacar con tu #{arma}"
					puts "#{nombre} ataca a #{bichonombre}!"
					puts "#{bichonombre} recibe #{armas[arma]} de daño"
					bichovida -= armas[arma]
					puntos += armas[arma] * 1.5
					gets
					break if bichovida <= 0
					dano = rand(5..30)
					puts "#{bichonombre} ataca a #{nombre}!"
					puts "#{nombre} recibe #{dano} de daño"
					vida -= dano
					gets		
					
				when "huir"
					if rand(1..6) >= 4
						huida = true
						bichovida = 0
					else
						puts "Ahhh No pudiste huir"
						gets
					end
				else
					puts "No conozco eso"
					gets
				end
		end
		break if vida <= 0 ## Fin logica de combate
		puts "-" * 20
		if huida == true
			puts "Huyes del bicho y sigues avanzando"
			puts "No obtienes nada porque huiste"
		elsif huida == false
			puts "Matas al bicho y sigues avanzando"
			loot = pool.sample
			inventario << loot
			puts "Has obtenido: #{loot}"
			puntos += loot.length * 2
		end
		gets
	end
end
system("cls") || system("clear")
puts "Perdiste"
puts "Gracias por jugar #{nombre}"
puts "Puntuación final: #{puntos}"
gets
