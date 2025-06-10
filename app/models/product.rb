class Product < ApplicationRecord
  include Product::Notifications
  has_many :subscribers, dependent: :destroy
  has_rich_text :description
  has_one_attached :featured_image
  validates :name, presence: true
  validates :inventory_count, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  after_update_commit :notify_subscribers, if: :back_in_stock?
end
