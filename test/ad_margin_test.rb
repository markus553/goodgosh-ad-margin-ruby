# frozen_string_literal: true

require "goodgosh/ad_margin"

model = GoodGosh::AdMargin
sample = {order_pence: 6500, dispatch_pence: 500, product_pence: 2300,
          payment_fee_pence: 200, return_cost_pence: 700,
          recovered_product_pence: 1500, profit_pence: 800}
{0 => 2700, 1 => 2699, 1000 => 2130, 2000 => 1560, 10000 => -3000}.each do |bps, expected|
  value = model.first_order_targets(**sample, return_rate_bps: bps)[:target_cpa_pence]
  raise "Expected #{expected}, got #{value} at #{bps} bps" unless value == expected
end
result = model.first_order_targets(**sample, return_rate_bps: 2000)
raise "Unexpected break-even CPA" unless result[:break_even_cpa_pence] == 2360
raise "Unexpected ROAS" unless (result[:min_net_roas] - 5200.0 / 1560).abs < 0.000001
rejected = model.first_order_targets(**sample, return_rate_bps: 10000)
raise "Infeasible ROAS" unless rejected[:min_net_roas].nil? && !rejected[:can_meet_profit_with_paid_acquisition]
[{return_rate_bps: -1}, {order_pence: 1.5}, {recovered_product_pence: 2400}].each do |invalid|
  begin
    model.first_order_targets(**sample.merge(invalid))
  rescue ArgumentError
    next
  end
  raise "Expected invalid inputs to be rejected: #{invalid}"
end
puts "11 checks passed"
