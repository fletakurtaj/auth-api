class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true

  # Never include the password hash in JSON responses.
  def as_json(options = {})
    super(options.merge(except: [*Array(options[:except]), :password_digest]))
  end
end
