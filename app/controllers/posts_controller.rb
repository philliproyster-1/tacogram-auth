class PostsController < ApplicationController

  # Challenge: Redirect non-logged-in users if they try to access 'new' or 'create'
  before_action :force_login, except: [:index]

  def index
    @posts = Post.all
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new
    @post["body"] = params["post"]["body"]
    @post["image_url"] = params["post"]["image_url"]

    # Step 3: Assign the post's user as the logged in user
    # This uses the @current_user variable we set up in ApplicationController
    @post["user_id"] = @current_user["id"]

    if @post.save
      redirect_to "/posts"
    else
      render :new
    end
  end

  private

  # This helper method handles the "Challenge" in Step 3
  def force_login
    if @current_user == nil
      flash["notice"] = "Please login first."
      redirect_to "/login"
    end
  end

end