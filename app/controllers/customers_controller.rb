require_relative '../views/customers_view'
require_relative '../models/customer'

class CustomersController
  def initialize(customer_repo)
    @customer_repo = customer_repo
    @customers_view = CustomersView.new
  end

  def list
    customers = @customer_repo.all
    @customers_view.display(customers)
  end

  def add
    name = @customers_view.ask_user_for(:name)
    address = @customers_view.ask_user_for(:address)
    customer = Customer.new(name:, address:)
    @customer_repo.create(customer)
    list
  end

  def edit
    list
    id = @customers_view.ask_user_for_id
    customer = @customer_repo.find(id)
    customer.name = @customers_view.edit('name', customer.name)
    customer.address = @customers_view.edit('address', customer.address)
    @customer_repo.save_csv
    list
  end

  def remove
    list
    id = @customers_view.ask_user_for_id
    @customer_repo.destroy(id)
    list
  end
end
