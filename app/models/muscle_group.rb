class MuscleGroup < ApplicationRecord
    has_many :exercises, dependent: :destroy
    # Dolaylı N:M İlişkisi: Bu kas grubunu hedefleyen egzersizler hangi antrenmanlarda yapıldı?
    has_many :workouts, through: :exercises
  end