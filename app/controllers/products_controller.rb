class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  def index
    @products = Product.all
    puts "Fetched Products:"
    @products.each do |product|
      puts product.inspect
    end
  end

  def show
    @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to products_path, notice: "Product deleted."
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def product_params
    params.require(:product).permit(:name, :description)
  end
end
