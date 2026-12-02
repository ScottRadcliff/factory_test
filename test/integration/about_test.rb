require "test_helper"

class AboutTest < ActionDispatch::IntegrationTest
  test "about page displays its heading and introduction" do
    get about_url

    assert_response :success
    assert_select "h1", count: 1
    assert_select "h1", text: "About Factory Test App", count: 1
    assert_select "p", text: "A small Rails application for testing the software factory.", count: 1
  end

  test "about page links back to home" do
    get about_url

    assert_select "a[href=?]", root_path, text: "Back to home", count: 1
  end
end
