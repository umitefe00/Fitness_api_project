# db/seeds.rb

# Temizlik
Exercise.destroy_all
Workout.destroy_all
User.destroy_all
Goal.destroy_all
MuscleGroup.destroy_all

puts "Veri tabanı temizlendi."

# 1. Hedefler (Goal)
goal1 = Goal.create!(name: "Kas Kütlesi Kazanımı", description: "Hipertrofi ve güç artışı.")
goal2 = Goal.create!(name: "Kilo Vermek", description: "Yağ yakımı ve kardiyo performansı.")

# 2. Kas Grupları
mg_chest = MuscleGroup.create!(name: "Göğüs")
mg_legs = MuscleGroup.create!(name: "Bacak")
mg_cardio = MuscleGroup.create!(name: "Kardiyo")

# 3. Kullanıcılar (Goal'e bağlı)
user1 = User.create!(name: "Emre Akın", email: "emre@mail.com", goal: goal1)
user2 = User.create!(name: "Selin Kaya", email: "selin@mail.com", goal: goal2)

# 4. Antrenmanlar
workout1 = user1.workouts.create!(date: Date.today.ago(1.day), duration_minutes: 60) # Emre'nin dünkü antrenmanı
workout2 = user2.workouts.create!(date: Date.today, duration_minutes: 45)          # Selin'in bugünkü antrenmanı

# 5. Egzersizler
# Emre'nin antrenmanı:
workout1.exercises.create!(name: "Bench Press", sets: 3, reps: 10, weight: 80.0, muscle_group: mg_chest)
workout1.exercises.create!(name: "Squat", sets: 4, reps: 8, weight: 100.0, muscle_group: mg_legs)

# Selin'in antrenmanı:
workout2.exercises.create!(name: "Koşu Bandı", sets: 1, reps: 30, weight: 0.0, muscle_group: mg_cardio)

puts "Test verileri başarıyla oluşturuldu."