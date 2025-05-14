class CreateWorkExperiences < ActiveRecord::Migration[8.0]
  def change
    create_table :work_experiences do |t|
      t.string :company_name
      t.string :job_title
      t.date :start_date
      t.date :end_date
      t.text :description
      t.references :resume, null: false, foreign_key: true

      t.timestamps
    end
  end
end
