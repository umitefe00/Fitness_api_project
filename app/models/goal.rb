class Goal < ApplicationRecord
    # Bire bir ilişki: Bir hedef sadece bir kullanıcıya aittir
    has_one :user, dependent: :nullify 
  end