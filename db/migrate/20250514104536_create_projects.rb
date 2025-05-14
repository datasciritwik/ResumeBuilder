class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name
      t.text :description
      t.string :technologies_used
      t.string :url
      t.references :resume, null: false, foreign_key: true

      t.timestamps
    end
  end
end
