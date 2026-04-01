defmodule RdsvDashboardWeb.PageController do
  use RdsvDashboardWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
