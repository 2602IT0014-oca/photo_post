class Post < ApplicationRecord
  belongs_to :user
  has_one_attached :image

  validates :title, presence: true, length: { maximum: 20 }
  validates :content, length: { maximum: 200 }

  def get_image(width, height)
    image.variant(resize_to_limit: [width, height]).processed
  end
end