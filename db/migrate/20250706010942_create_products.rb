class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.belongs_to :company, null: false, foreign_key: true
      t.string :name
      t.decimal :price, precision: 8, scale: 2

      t.timestamps
    end
  end
end
