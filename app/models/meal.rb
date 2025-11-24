class Meal
  attr_accessor :id, :name, :price

  def initialize(attr = {})
    @id = attr[:id].to_i
    @name = attr[:name]
    @price = attr[:price].to_i
  end
end
