require "test_helper"

class HomeTest < ActionDispatch::IntegrationTest
  test "home page loads" do
    get root_url
    assert_response :success
  end

  test "home page displays the app heading" do
    get root_url
    assert_select "h1", text: "Factory Test App", count: 1
    assert_select "p", text: "Your Rails app is ready to build on.", count: 1
  end

  test "home page links to about" do
    get root_url
    assert_select "a[href=?]", about_path, text: "About", count: 1
  end
end
