class User < ApplicationRecord
  belongs_to :group, optional: true
  validates :username, presence: true


  # callbacks for validations
  before_validation :titleize_name
  after_validation :log_errors
  after_initialize :after_initialize_callback
  after_find :after_find_callback
  after_touch :after_touch_callback
  # callbacks for saving records
  before_save :email_exist
  around_save :log_saving
  # callbacks for creation
  before_create :before_create_callback
  around_create :around_create_callback
  after_create :after_create_callback
  # callbacks for updations
  before_update :before_update_callback
  around_update :around_update_callback
  after_update :after_update_callback
  # destroy callbacks
  before_destroy :before_destroy_callback
  around_destroy :around_destroy_callback
  after_destroy :after_destroy_callbaack
  # transaction callbacks
  after_commit :after_commit_callback
  after_rollback :after_rollback_callback

  # before_validation :ensure_username_has_value, on: :create # Registering callbaacks to fire on life cycle events

  # macro style class methods using blocks
  # before_validation do
  #   self.username = email if username.blank?
  # end


  # using proc
  #   before_validation ->(user){user.username = user.email
  # if user.username.blank?}


  # custom callback object
  # before_validation AddUsername

  private
  # macro style class method that calls an ordinary method
  # def ensure_username_has_value
  #   if username.blanks?
  #     self.username = email
  #   end
  # end
  def titleize_name
    self.username = username.downcase.titleize if username.present?
    Rails.logger.info("Name titleized to #{username}")
  end

  def log_errors
    if errors.any?
      Rails.logger.error("Validation failed: #{errors.full_message.join(', ')}")
    end
  end

  def email_exist
    self.email = email.present?
    Rails.logger.info("Email exist for user: #{username}")
  end

  def log_saving
    Rails.logger.info("Saving user with email: #{email}")
    yield
    Rails.logger.info("User saved with email: #{email}")
  end

  def update_cache
    Rails.cache.write([ "user_data", self ], attributes)
    Rails.logger.info("Updated Cache")
  end
end

def after_initialize_callback
  puts "=> after initialize: User object initialized(username: #{username.inspect})"
end
def after_find_callback
  puts "=> after find: found user #{username}"
end
def after_touch_callback
  puts "=>after touch: user #{username} was touched"
end
def before_create_callback
  puts "=> Before create: About to create user #{self.username}"
end

def around_create_callback
  puts "=> Around create(before yeild)"
  yield
  puts "=> Around create (after yeild)"
end

def after_create_callback
  puts "=> After create: Created user #{self.username}"
end

def before_update_callback
  puts "=> before update: updting #{username}"
end

def around_update_callback
  puts "=> Around update (before yeild)"
  yield
  puts "=>around update (after yeild)"
end

def after_update_callback
  puts "=>after update: updated user #{username}"
end

def before_destroy_callback
  puts "=> before destroy: Preparing to destroy #{username}"
end
def around_destroy_callback
  puts "=> around destroy (before yeild)"
  yield
  puts "=> around destroy (after yeild)"
end

def after_destroy_callbaack
  puts "=> after destroy: #{username} destroyed"
end
def after_commit_callback
  puts "=> after commit: Transaction commited for #{self.username}"
end

def after_rollback_callback
  puts "=> after rollback: Transaction rolled back for #{self.username}"
end


# class AddUsername
#   def self.before_validation(record)
#     if record.username.blank?
#       record.username = record.email
#     end
#   end
# end
