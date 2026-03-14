class UsersController < ApplicationController
    def create
        user = User.new (user_params)

        if user.save
            if params[:posts]
                params[:posts].each do |p|
                    user.posts.create(title: p[:title], status: p[:status])
                end
            end
            
            render json: user, indlude: :posts
        else
            render json: {errors: user.errors.full_messages}, status: 422
        end
    end


    private 

    def user_params
        params.require(:user).permit(:email, :full_name)
    end
end
