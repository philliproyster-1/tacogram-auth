class ApplicationController < ActionController::Base
  before_action :current_user

  def current_user
    # Find the user by the ID stored in the session cookie
    @current_user = User.find_by({ "id" => session["user_id"] })
  end
end