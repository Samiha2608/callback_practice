class Group < ApplicationRecord
  has_many :users,
           before_add: :before_adding_user,
           after_add: :after_adding_user,
           before_remove: :before_removing_user,
           after_remove: :after_removing_user

  private

  def before_adding_user(user)
    puts "===> BEFORE ADD: About to add #{user.username} to group #{name}"
  end

  def after_adding_user(user)
    puts "===> AFTER ADD: Added #{user.username} to group #{name}"
  end

  def before_removing_user(user)
    puts "===> BEFORE REMOVE: About to remove #{user.username} from group #{name}"
  end

  def after_removing_user(user)
    puts "===> AFTER REMOVE: Removed #{user.username} from group #{name}"
  end
end
