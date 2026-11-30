# This site has no sessions or user data, so a throwaway key is fine when the
# host doesn't provide SECRET_KEY_BASE (and there's no config/master.key).
if Rails.env.production? && ENV["SECRET_KEY_BASE"].blank? && !File.exist?(Rails.root.join("config/master.key"))
  Rails.application.config.secret_key_base = SecureRandom.hex(64)
end
