ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email, :notes, :image

  # Filters (DO NOT use _cont or anything fancy)
  filter :full_name
  filter :email
  filter :phone_number
  filter :created_at

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email
    column :created_at
    actions
  end

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email
      row :notes
      row :created_at
      row :image do |customer|
        if customer.image.attached?
          image_tag customer.image, width: 150
        end
      end
    end
  end
end