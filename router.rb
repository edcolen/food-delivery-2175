class Router
  def initialize(meals_controller, customers_controller)
    @running = true
    @meals_controller = meals_controller
    @customers_controller = customers_controller
  end

  def run
    title
    display_options while @running
    puts 'Bye!!!'
  end

  def stop!
    @running = false
  end

  def display_options
    puts ''.center(40, '-')
    puts ''
    puts 'What do you want to do?'
    puts '1 - Access meals menu'
    puts '2 - Access customers menu'
    puts '0 - Exit'
    action = gets.chomp.to_i
    dispatch(action)
  end

  def dispatch(action)
    title
    case action
    when 1 then display_meals_menu
    when 2 then display_customers_menu
    when 0 then stop!
    else
      puts 'Invalid option'
    end
  end

  def display_meals_menu
    puts '1 - List all meals'
    puts '2 - Add a meal'
    puts '3 - Edit a meal'
    puts '4 - Delete a meal'
    puts '0 - Exit'
    meals_action = gets.chomp.to_i
    dispatch_meals(meals_action)
  end

  def dispatch_meals(meals_action)
    title
    case meals_action
    when 1 then @meals_controller.list
    when 2 then @meals_controller.add
    when 3 then @meals_controller.edit
    when 4 then @meals_controller.remove
    when 0 then stop!
    else
      puts 'Invalid option'
    end
  end

  def display_customers_menu
    puts '1 - List all customers'
    puts '2 - Add a customer'
    puts '3 - Edit a customer'
    puts '4 - Delete a customer'
    puts '0 - Exit'
    customers_action = gets.chomp.to_i
    dispatch_customers(customers_action)
  end

  def dispatch_customers(customers_action)
    title
    case customers_action
    when 1 then @customers_controller.list
    when 2 then @customers_controller.add
    when 3 then @customers_controller.edit
    when 4 then @customers_controller.remove
    when 0 then stop!
    else
      puts 'Invalid option'
    end
  end

  def title
    print `clear`
    puts ''.center(40, '=')
    puts ' Food Delivery '.center(40, '=')
    puts ''.center(40, '=')
    puts ''
  end
end
