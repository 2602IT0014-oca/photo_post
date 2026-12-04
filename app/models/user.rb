class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy
  has_one_attached :avatar

  validates :name, presence: true, length: { maximum: 20 }

  def get_avatar(width, height)
    unless avatar.attached?
      file_path = Rails.root.join("app/assets/images/NoImage.png")
      avatar.attach(io: File.open(file_path), filename: "NoImage.png", content_type: "image/png")
    end
    avatar.variant(resize_to_limit: [width, height]).processed
  end
end