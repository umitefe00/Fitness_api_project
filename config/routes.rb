Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Antrenmanları ve detaylarını gösterir
      resources :workouts, only: [:index, :show]
      # Kullanıcıları ve hedeflerini gösterir
      resources :users, only: [:index, :show]
    end
  end
end