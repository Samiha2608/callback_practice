class CreateBirthdayCakes < ActiveRecord::Migration[7.2]
  def change
    create_table :birthday_cakes do |t|
      t.timestamps
    end
  end
end
