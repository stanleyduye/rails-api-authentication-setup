# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Todo.destroy_all
User.destroy_all

statuses = %w[started backlog done]
user1 = User.create!(email: "user1@user.com", password: "password", password_confirmation: "password")
user2 = User.create!(email: "user2@user.com", password: "password", password_confirmation: "password")

20.times do |index|
  Todo.create!(title: Faker::Movie.title, status: statuses[1 + rand(statuses.count)], is_completed: [ true, false ].sample, user: [ user1, user2 ].sample)
end

puts "Created #{user1.email}"
puts "Created #{user2.email}"
puts "Created #{Todo.count} Todo items"
