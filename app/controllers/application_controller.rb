class ApplicationController < ActionController::Base

  def calculate_payment(amount, interest_rate, term)

    monthly_rate = interest_rate/100/12
    amount * ( (monthly_rate * ( 1 + monthly_rate)**term)  / ( ( 1 + monthly_rate )**term - 1) )
    
  end

  def interest_calculate(schedules)
    interest_total = 0
    schedules.each do |schedule|
      interest = schedule[0]
      interest_total += interest
    end
    interest_total
  end

  def amortization_table(amount, interest_rate, term ,payment)
    stuff = []
    payment_number = 1
    interest_total = 0
        
    term.times do
        interest_payment = amount * interest_rate/100/12
        principle_payment = payment-interest_payment
        amount = amount-principle_payment
        payment_number = payment_number
        stuff << [interest_payment, principle_payment, amount, payment_number]
        payment_number += 1
        interest_total += interest_payment
      end
    stuff
    
  end

end
