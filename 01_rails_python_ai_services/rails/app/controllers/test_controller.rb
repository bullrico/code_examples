# This file will be copied to app/controllers after Rails is initialized
class TestController < ApplicationController
  def analyze
    result = AiService.analyze_text(params[:text] || "Test text")
    render json: result
  end
end