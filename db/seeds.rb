# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Restaurant.destroy_all

puts "Creating restaurants..."

Restaurant::CATEGORIES.sample # solo para recordar que existe la constante

Restaurant.create!(name: "Epicure", address: "75008 Paris", phone_number: "01 45 62 11 11", category: "french")
Restaurant.create!(name: "Sushiya", address: "Tokyo 100-0001", phone_number: "03-1234-5678", category: "japanese")
Restaurant.create!(name: "Trattoria Roma", address: "Via Veneto 10, Roma", phone_number: "+39 06 123456", category: "italian")
Restaurant.create!(name: "Wok House", address: "Shanghai Rd 88", phone_number: "+86 21 9876 5432", category: "chinese")
Restaurant.create!(name: "Leuven Café", address: "Brussels Center", phone_number: "+32 2 555 1212", category: "belgian")

puts "Done!"
