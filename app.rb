# Ruby Sinatra analytics app (build variant 4)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-analytics-123"

ITEMS = []

get "/analyticss" do
  ITEMS.join("\n")
end

post "/analyticss" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
