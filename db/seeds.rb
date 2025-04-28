require 'faker'


# db/seeds.rb

puts "Seeding started..."

# 1. Create 4 Categories
categories = [
  { name: 'Fashion', description: 'Trendy clothes and accessories' },
  { name: 'Footwear', description: 'Latest footwear trends' },
  { name: 'Accessories', description: 'Trendy accessories' },
  { name: 'Outerwear', description: 'Stylish jackets, coats, and more' }
]

categories.each do |category|
  Category.find_or_create_by!(name: category[:name]) do |cat|
    cat.description = category[:description]
  end
end

puts "Fashion categories created."

# 2. Create 10 Admins (users)
province_ids = Province.pluck(:id)  # Fetching all province IDs from the provinces table
10.times do
  Admin.create!(
    username: Faker::Internet.username,
    password_digest: Faker::Internet.password(min_length: 8),
    province_id: province_ids.sample,  # Assigning a random province ID to each admin
    administrator: [true, false].sample
  )
end

puts "10 admins created."

puts "Seeding finished successfully! 🌱"



# 3. Create 130 Fashion Products
category_ids = Category.pluck(:id)

130.times do
  Product.create!(
    name: Faker::Commerce.product_name,
    description: Faker::Lorem.sentence(word_count: 10), 
    price: Faker::Commerce.price(range: 20.0..200.0),  
    on_sale: [true, false].sample,                      
    new_arrival: [true, false].sample,                
    category_id: category_ids.sample                   
  )
end

puts "130 fashion products created."

puts "Seeding finished successfully! 🌱"
