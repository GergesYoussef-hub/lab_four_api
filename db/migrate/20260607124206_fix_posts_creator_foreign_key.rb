class FixPostsCreatorForeignKey < ActiveRecord::Migration[8.1]
  def change
    if foreign_key_exists?(:posts, column: :creator_id)
      remove_foreign_key :posts, column: :creator_id
    end

    add_foreign_key :posts, :users, column: :creator_id
  end
end
