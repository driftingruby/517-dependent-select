# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Company.find_or_initialize_by(name: "Apple") do |company|
  company.products.find_or_initialize_by(name: "iPhone 15") do |product|
    product.price = 999.99
  end
  company.products.find_or_initialize_by(name: "MacBook Pro") do |product|
    product.price = 1999.99
  end
  company.products.find_or_initialize_by(name: "iPad Air") do |product|
    product.price = 599.99
  end
end.save!

Company.find_or_initialize_by(name: "Samsung") do |company|
  company.products.find_or_initialize_by(name: "Galaxy S23") do |product|
    product.price = 899.99
  end
  company.products.find_or_initialize_by(name: "Galaxy Tab S8") do |product|
    product.price = 699.99
  end
  company.products.find_or_initialize_by(name: "Galaxy Book Pro") do |product|
    product.price = 1499.99
  end
end.save!

Company.find_or_initialize_by(name: "Google") do |company|
  company.products.find_or_initialize_by(name: "Pixel 8") do |product|
    product.price = 799.99
  end
  company.products.find_or_initialize_by(name: "Pixel Tablet") do |product|
    product.price = 499.99
  end
  company.products.find_or_initialize_by(name: "Chromebook Pixel") do |product|
    product.price = 1299.99
  end
end.save!

Company.find_or_initialize_by(name: "Microsoft") do |company|
  company.products.find_or_initialize_by(name: "Surface Pro 9") do |product|
    product.price = 1099.99
  end
  company.products.find_or_initialize_by(name: "Surface Laptop 5") do |product|
    product.price = 1299.99
  end
  company.products.find_or_initialize_by(name: "Xbox Series X") do |product|
    product.price = 499.99
  end
end.save!
