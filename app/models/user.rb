class User < ApplicationRecord
    has_many :posts, dependent: :destroy

    validates :email, presence: true, uniqueness: true
    validates :full_name, presence: true
end
