class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    answer = Answer.find(params[:answer_id])
    comment = answer.comments.build(comment_params)
    comment.user = current_user

    if comment.save
      redirect_back fallback_location: questions_path
    else
      redirect_back fallback_location: questions_path, alert: "Comment cannot be empty"
    end
  end

  def destroy
    comment = Comment.find(params[:id])
    comment.destroy if comment.user == current_user
    redirect_back fallback_location: questions_path
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end