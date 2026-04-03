require 'date'

date = nil

loop do
  print "Enter your birth date (dd/mm/yyyy): "
  input = gets&.chomp
  next if input.nil? || input.empty?
  begin
    date = Date.strptime(input, "%d/%m/%Y")
    break
  rescue ArgumentError
    puts "Invalid date! Please try again."
  end
end

today = Date.today
age = today.year - date.year
age -= 1 if Date.new(today.year, date.month, date.day) > today

puts "You are #{age} years old."