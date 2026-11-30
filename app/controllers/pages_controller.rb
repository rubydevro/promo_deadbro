class PagesController < ApplicationController
  DEADBRO_URL = ENV.fetch("DEADBRO_URL", "https://www.deadbro.com")

  def home
    expires_in 10.minutes, public: true
  end
end
