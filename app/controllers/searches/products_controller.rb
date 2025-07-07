module Searches
  class ProductsController < ApplicationController
    def index
      @products = Product.where(filter_by_company)
      render json: @products.to_json
    end

    private

    def filter_by_company
      return {} unless params[:company_id].present?

      { company_id: params[:company_id] }
    end
  end
end
