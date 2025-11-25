# frozen_string_literal: true

class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  PROVIDERS = {
    "google_oauth2" => "Google",
    "github" => "GitHub"
  }.freeze

  def google_oauth2
    handle_auth("google_oauth2")
  end

  def github
    handle_auth("github")
  end

  def failure
    strategy = request.params["strategy"] || request.env["omniauth.strategy"]&.name
    kind = (PROVIDERS[strategy] || strategy || "Provider").to_s.titleize

    err = request.env["omniauth.error"]

    reason =
      if err&.respond_to?(:error_reason)
        err.error_reason
      elsif err&.respond_to?(:error_description)
        err.error_description
      elsif err&.respond_to?(:error)
        err.error.to_s
      elsif err&.respond_to?(:message)
        err.message
      else
        params[:message] || "Unknown error" # rubocop:disable Style/StringLiterals
      end

    Rails.logger.error("[OmniAuth failure] #{kind}: #{reason.inspect} (#{err.class if err})")
    redirect_to root_path,
                alert: I18n.t("devise.omniauth_callbacks.failure", kind: kind, reason: reason)
  end

  private

  def handle_auth(provider)
    auth_data = request.env["omniauth.auth"]
    @user = User.from_omniauth(auth_data)

    if @user.persisted?
      flash[:notice] = I18n.t("devise.omniauth_callbacks.success", kind: PROVIDERS[provider])
      sign_in_and_redirect @user, event: :authentication
    else
      session["devise.#{provider}_data"] = auth_data.slice("provider", "uid", "info")
      redirect_to new_user_registration_url,
                  alert: I18n.t("devise.omniauth_callbacks.failure")
    end
  end
end
