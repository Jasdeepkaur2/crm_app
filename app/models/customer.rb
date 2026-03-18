class Customer < ApplicationRecord
  has_one_attached :image

  validates :full_name, presence: true

  # Allow ActiveAdmin / Ransack to search these fields
  def self.ransackable_attributes(auth_object = nil)
    ["id", "full_name", "phone_number", "email", "notes", "created_at", "updated_at"]
  end
end