require "test_helper"

class HomeTest < ActionDispatch::IntegrationTest
  test "home page loads" do
    get root_url
    assert_response :success
  end

  test "home page displays the app heading" do
    get root_url
    assert_select "h1", text: "Factory Test App", count: 1
    assert_select "p", text: "Your Rails app is ready to build on."
  end

  test "about page loads and displays its content" do
    get "/about"

    assert_response :success
    assert_select "h1", count: 1
    assert_select "h1", text: "About Factory Test App", count: 1
    assert_select "p", text: "A small Rails application for testing the software factory."
  end

  test "home and about pages link to each other" do
    get root_url
    assert_select "a[href=?]", "/about", text: "About"

    get about_url
    assert_select "a[href=?]", "/", text: "Back to home"
  end
end
