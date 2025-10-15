# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all
Review.destroy_all

restaurants = [
  { name: "Chez Ruby",      address: "Av. Córdoba 1234, CABA",   phone_number: "+54 11 4000-1000", category: "french"  },
  { name: "Pasta al Dente", address: "Av. Santa Fe 2000, CABA",  phone_number: "+54 11 4000-1001", category: "italian" },
  { name: "Nippon Code",    address: "Av. Callao 1500, CABA",    phone_number: "+54 11 4000-1002", category: "japanese"},
  { name: "Dragon Palace",  address: "Av. Belgrano 2500, CABA",  phone_number: "+54 11 4000-1003", category: "chinese" },
  { name: "Bruxelles Bar",  address: "Av. Rivadavia 3000, CABA", phone_number: "+54 11 4000-1004", category: "belgian" }
]

puts "Creating restaurants..."
restaurants.each do |attrs|
  r = Restaurant.create!(attrs)
  r.reviews.create!(content: "Excelente", rating: 5)
  r.reviews.create!(content: "Bien", rating: 3)
end

puts "Done: #{Restaurant.count} restaurants, #{Review.count} reviews."
