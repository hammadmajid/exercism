defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
    hourly_rate * 8.0
  end

  def apply_discount(before_discount, discount) do
    before_discount * (1 - discount / 100)
  end

  def monthly_rate(hourly_rate, discount) do
    rate = hourly_rate * 8.0 * 22
    discounted = rate * (1 - discount / 100)
    trunc(Float.ceil(discounted))
  end

  def days_in_budget(budget, hourly_rate, discount) do
    daily = hourly_rate * 8.0 * (1 - discount / 100)
    Float.floor(budget / daily, 1)
  end
end