class CreateEducations < ActiveRecord::Migration[8.0]
  def change
    create_table :educations do |t|
      t.string :institution_name
      t.string :degree
      t.string :field_of_study
      t.date :start_date
      t.date :end_date
      t.text :description
      t.references :resume, null: false, foreign_key: true

      t.timestamps
    end
  end
end
