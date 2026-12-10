# GOOD GOSH! Ad Margin for Ruby

An offline, dependency-free calculator for ecommerce teams estimating a first-order acquisition budget after refunds. Use it in Rails services, batch reports or a command-line script. Requires Ruby 3.2+.

```sh
gem install goodgosh-ad-margin
```

```ruby
require "goodgosh/ad_margin"

targets = GoodGosh::AdMargin.first_order_targets(
  order_pence: 6500, dispatch_pence: 500, product_pence: 2300,
  payment_fee_pence: 200, return_cost_pence: 700, recovered_product_pence: 1500,
  profit_pence: 800, return_rate_bps: 2000
)
puts targets[:break_even_cpa_pence] # 2360 (£23.60)
puts targets[:target_cpa_pence] # 1560 (£15.60)
```

Enter amounts consistently net of tax, and probabilities in basis points (2,000 = 20%). The model assumes full refunds and that outbound fulfilment and payment fees aren't recovered. The CPA ceiling is rounded down to whole pence; a negative result is a shortfall, not spend. The net ROAS threshold is based on retained order revenue and is absent if there's no viable positive CPA. This does not model attribution, partial refunds, overhead or repeat purchases.

Run `ruby -Ilib test/ad_margin_test.rb` to check the model locally.

[GOOD GOSH! documentation, formula and worked example](https://goodgosh.studio/return-adjusted-ad-budget/)

Apache-2.0.
