class User < ApplicationRecord
  # Bire bir ilişki: Bir kullanıcının bir hedefi vardır
  belongs_to :goal, optional: true 
  has_many :workouts, dependent: :destroy
end