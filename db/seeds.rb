require "csv"

Product.destroy_all
Category.destroy_all

csv_file = Rails.root.join("db/products.csv")

CSV.foreach(csv_file, headers: true) do |row|
  category = Category.find_or_create_by!(
    name: row["category"]
  )

  Product.create!(
    title: row["name"],
    description: row["description"],
    price: row["price"],
    stock_quantity: row["stock quantity"],
    category: category
  )
end

puts "#{Category.count} categories created"
puts "#{Product.count} products created"