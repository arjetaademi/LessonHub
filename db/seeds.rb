# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb
require "faker"

# Fshi të gjitha postet ekzistuese
Post.destroy_all   # ose: Post.delete_all

puts "Seeding posts..."

Post.create!(
  title: "Create a Todo App with Rails 7 and Hotwire",
  video_url: "https://www.youtube.com/embed/dtfH5h0uc6Y?si=2gdKVAXP_kf5BdtO",
  created_at: Faker::Time.backward(days: 7),
  updated_at: Time.current,
  pro: true
)

Post.create!(
  title: "Adding a Model explained in  our Projetcs",
  video_url: "https://www.youtube.com/embed/Gzoet9B7-Ws?si=xNlO-4jydkTVUQoI",
  created_at: Faker::Time.backward(days: 3),
  updated_at: Time.current
)

Post.create!(
  title: "Adding CRUD actions to our Projects",
  video_url: "https://www.youtube.com/embed/03nVnmCu4hg?si=UlE7syW0ToaphEZJ",
  created_at: Faker::Time.backward(days: 5),
  updated_at: Time.current,
  pro: true
)

Post.create!(
  title: "Active Record explained in our Projects ",
  video_url: "https://www.youtube.com/embed/n0TPEsKE9v0?si=_yBSQ5Su3ITZ-YfJ",
  created_at: Faker::Time.backward(days: 7),
  updated_at: Time.current
)

Category.create! ( [
  { name: "Ruby" },
  { name: "Rails" },
  { name: "Javascript" },
  { name: "DevOps" }
])


puts "Email: #{Rails.application.credentials.dig(:admin, :email).inspect}"

 admin_email = Rails.application.credentials.dig(:admin, :email)
 admin_password = Rails.application.credentials.dig(:admin, :password)

 if admin_email.present? && admin_password.present?
   unless User.exists?(email: admin_email)
     User.create!(
       email: admin_email,
      password: admin_password,
        password_confirmation: admin_password,
               subscribed: true
    )
     puts "✅ Admin user created "
   else
     puts "ℹ️ Admin user already exists."
   end
 else
   puts "⚠️ Admin credentials not found in credentials file"
 end
 puts "✅ Done seeding!"
