# Rails.application.routes.draw do
#   get "resumes/index"
#   get "resumes/show"
#   get "resumes/new"
#   get "resumes/create"
#   get "resumes/edit"
#   get "resumes/update"
#   get "resumes/destroy"
#   devise_for :users
#   # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

#   # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
#   # Can be used by load balancers and uptime monitors to verify that the app is live.
#   # get "up" => "rails/health#show", as: :rails_health_check

#   # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
#   # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
#   # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

#   # Defines the root path route ("/")
#   root "resumes#index"
  
# end


# config/routes.rb
Rails.application.routes.draw do
  devise_for :users
  root to: "resumes#index" # Or a landing page
  resources :resumes do
    # Nested resources for sections if you manage them on separate pages
    resources :work_experiences, except: [:index, :show]
    resources :educations, except: [:index, :show]
    resources :skills, except: [:index, :show]
    resources :projects, except: [:index, :show]
  end
end
