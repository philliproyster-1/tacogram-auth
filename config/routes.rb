Rails.application.routes.draw do
  resources "users"
  resources "posts"
  resources "sessions"
  
  get "/login", :controller => "sessions", :action => "new"
  get "/logout", :controller => "sessions", :action => "destroy"
  
  root "posts#index" 
end