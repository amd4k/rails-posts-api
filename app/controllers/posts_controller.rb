class PostsController < ApplicationController
    def index
        posts = Post.includes(:user)
        render json: posts.as_json(include: :user)

    end

    def update
        post = Post.find(params[:id])

        if post.update(post_params)
            render json: post
        else
            render json: {errors: post.errors.full_messages}, status: 422
        end
    end

    private
    
    def post_params
      params.permit(:title, :status)
    end
end
