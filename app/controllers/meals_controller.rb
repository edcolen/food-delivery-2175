require_relative '../views/meals_view'
require_relative '../models/meal'

class MealsController
  def initialize(meal_repo)
    @meal_repo = meal_repo
    @meals_view = MealsView.new
  end

  def list
    meals = @meal_repo.all
    @meals_view.display(meals)
  end

  def add
    name = @meals_view.ask_user_for(:name)
    price = @meals_view.ask_user_for(:price).to_i
    meal = Meal.new(name:, price:)
    @meal_repo.create(meal)
    list
  end

  def edit
    list
    id = @meals_view.ask_user_for_id
    meal = @meal_repo.find(id)
    meal.name = @meals_view.edit('name', meal.name)
    meal.price = @meals_view.edit('price', meal.price).to_i
    @meal_repo.save_csv
    list
  end

  def remove
    list
    id = @meals_view.ask_user_for_id
    @meal_repo.destroy(id)
    list
  end
end
