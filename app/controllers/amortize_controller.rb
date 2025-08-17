class AmortizeController < ApplicationController
  
  def index
    
  end
  
  def calculate
    @params = params
  end
  
  def payments
    if params[:amount].nil?
      @payment = 0
    else
      @payment = calculate_payment(params[:amount].to_f,params[:interest_rate].to_f,params[:term].to_i)
    end
    @schedules = amortization_table(params[:amount].to_f,params[:interest_rate].to_f,params[:term].to_i, @payment)
    @loan_total = params[:amount]
    @interest_total = interest_calculate(@schedules)
    p params
    
  end
end
