require 'net/http'
require 'json'
require 'digest'

class AiService
  def self.analyze_text(text)
    uri = URI("#{ENV['AI_SERVICE_URL']}/analyze-text")
    http = Net::HTTP.new(uri.host, uri.port)
    
    request = Net::HTTP::Post.new(uri)
    request['Content-Type'] = 'application/json'
    request['Authorization'] = "Bearer #{Digest::SHA256.hexdigest(ENV['API_SECRET'])}"
    request.body = { text: text }.to_json
    
    response = http.request(request)
    JSON.parse(response.body)
  rescue => e
    { error: e.message }
  end
end