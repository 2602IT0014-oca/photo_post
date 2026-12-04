Rails.application.routes.draw do
  devise_for :users

  devise_scope :user do
    root to: "devise/sessions#new"
  end

  get "mypage", to: "users#show", as: :mypage
  resources :users, only: [:edit, :update]
  resources :posts, only: [:index, :show, :new, :create]

  get "up" => "rails/health#show", as: :rails_health_check
end