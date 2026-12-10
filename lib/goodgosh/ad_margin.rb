# frozen_string_literal: true

module GoodGosh
  # First-order ecommerce unit economics with full refunds.
  module AdMargin
    VERSION = "0.1.0"
    BASIS = 10_000
    MAX_PENCE = 100_000_000

    # Money inputs are integer pence and return_rate_bps is in basis points.
    # Fixed expenses, repeat purchases, tax and partial refunds are excluded.
    def self.first_order_targets(order_pence:, dispatch_pence:, product_pence:,
                                 payment_fee_pence:, return_cost_pence: 0,
                                 recovered_product_pence: 0, profit_pence: 0,
                                 return_rate_bps: 0)
      money = [order_pence, dispatch_pence, product_pence, payment_fee_pence,
               return_cost_pence, recovered_product_pence, profit_pence]
      unless money.all? { |value| value.is_a?(Integer) && value.between?(0, MAX_PENCE) }
        raise ArgumentError, "Money must be nonnegative integer pence, up to £1m"
      end
      unless return_rate_bps.is_a?(Integer) && return_rate_bps.between?(0, BASIS)
        raise ArgumentError, "Return rate must be an integer from 0 to 10,000"
      end
      if recovered_product_pence > product_pence
        raise ArgumentError, "Recovered product value cannot exceed its original cost"
      end

      retained = order_pence * (BASIS - return_rate_bps)
      contribution = retained - (dispatch_pence + product_pence + payment_fee_pence) * BASIS -
                     (return_cost_pence - recovered_product_pence) * return_rate_bps
      target_cpa = (contribution - profit_pence * BASIS).div(BASIS)

      {
        expected_retained_revenue_pence: retained.fdiv(BASIS),
        expected_contribution_pence: contribution.fdiv(BASIS),
        break_even_cpa_pence: contribution.div(BASIS),
        target_cpa_pence: target_cpa,
        can_meet_profit_with_paid_acquisition: target_cpa.positive?,
        min_net_roas: target_cpa.positive? ? retained.fdiv(BASIS * target_cpa) : nil
      }.freeze
    end
  end
end
