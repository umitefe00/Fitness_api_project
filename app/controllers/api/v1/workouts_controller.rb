class Api::V1::WorkoutsController < ApplicationController
    # GET /api/v1/workouts
    def index
      # Kullanıcıyı ve egzersizleri önyükle
      @workouts = Workout.all.includes(user: :goal, exercises: :muscle_group) 
      render json: @workouts, include: [
        user: { include: :goal }, 
        exercises: { include: :muscle_group }
      ]
    end
  
    # GET /api/v1/workouts/:id
    def show
      @workout = Workout.find(params[:id])
      # Kullanıcı (ve hedefi), Egzersizler (ve kas grupları) dahil
      render json: @workout, include: [
        user: { include: :goal }, 
        exercises: { include: :muscle_group }
      ]
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Antrenman bulunamadı" }, status: :not_found
    end
  end