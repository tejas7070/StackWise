class LikesController < ApplicationController
  before_action :authenticate_user!

  def like
    answer = Answer.find(params[:id])

    like = answer.likes.find_by(user: current_user)

    if like
      like.destroy
    else
      answer.likes.create(user: current_user)
    end

    redirect_back fallback_location: questions_path
  end
end