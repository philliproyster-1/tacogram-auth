class SessionsController < ApplicationController
  def new
    # This just renders the login form (app/views/sessions/new.html.erb)
  end

  def create
    # 1. find user by email
    @user = User.find_by({ "email" => params["email"] })

    # 2. if user exists
    if @user
      # 3. authenticate (i.e. check) their password
      if BCrypt::Password.new(@user["password"]) == params["password"]
        # 4. if authentication succeeds: store the user's id in a secure cookie
        session["user_id"] = @user["id"]

        # 5. redirect to /posts with a flash message
        flash["notice"] = "Welcome, #{@user["first_name"]}!"
        redirect_to "/posts"
      else
        # 6. if authentication fails: redirect to /login with a flash message
        flash["notice"] = "Incorrect password."
        redirect_to "/login"
      end
    else
      # if no user is found: redirect to /login with a flash message
      flash["notice"] = "Email not found."
      redirect_to "/login"
    end
  end

  def destroy
    # logout a user in the destroy action
    session["user_id"] = nil
    flash["notice"] = "Goodbye!"
    redirect_to "/login"
  end
end