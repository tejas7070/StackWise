Rails.application.routes.draw do
  devise_for :users

  resources :questions do
    resources :answers do
      post :like, on: :member, to: "likes#like"
      resources :comments, only: [:create, :destroy]

      member do
        patch :accept
        patch :reject
      end
    end
  end

  root "questions#index"
end