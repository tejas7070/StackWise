class Answer < ApplicationRecord
  belongs_to :question
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  enum :status, { under_review: 0, accepted: 1, rejected: 2 }
  validates :content, presence: true
end
