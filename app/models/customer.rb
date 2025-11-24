class Customer
  attr_accessor :id, :name, :address

  def initialize(attr = {})
    @id = attr[:id].to_i
    @name = attr[:name]
    @address = attr[:address]
  end
end
