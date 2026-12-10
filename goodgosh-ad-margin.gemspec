# frozen_string_literal: true

require_relative "lib/goodgosh/ad_margin"

Gem::Specification.new do |spec|
  spec.name = "goodgosh-ad-margin"
  spec.version = GoodGosh::AdMargin::VERSION
  spec.authors = ["GOOD GOSH!"]
  spec.summary = "Calculate return-adjusted ecommerce ad margins and CPA ceilings"
  spec.description = "Dependency-free first-order unit economics: model full refunds, shipping, fees and stock recovery to estimate break-even CPA, profit-preserving CPA and net ROAS."
  spec.homepage = "https://goodgosh.studio/return-adjusted-ad-budget/"
  spec.license = "Apache-2.0"
  spec.required_ruby_version = ">= 3.2"
  spec.files = ["lib/goodgosh/ad_margin.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]
  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "documentation_uri" => spec.homepage,
    "rubygems_mfa_required" => "true"
  }
end
