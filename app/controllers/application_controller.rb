class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  skip_forgery_protection

  # ログイン・サインアップ後はマイページへ遷移
  def after_sign_in_path_for(resource)
    mypage_path
  end

  # ログアウト後は初期画面（ログイン画面）へ遷移
  def after_sign_out_path_for(resource)
    root_path
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :avatar])
  end
end