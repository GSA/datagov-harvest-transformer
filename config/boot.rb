# frozen_string_literal: true

ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../Gemfile', __dir__)

require 'bundler/setup' # Set up gems listed in the Gemfile.
require 'bootsnap/setup' # Speed up boot time by caching expensive operations.

# thor 0.20 (pinned by adiwg-mdtranslator) merges into DidYouMean::SPELL_CHECKERS,
# which was removed in Ruby 3.4. Remove once mdtranslator allows thor >= 1.0.
require 'did_you_mean'
DidYouMean.const_set(:SPELL_CHECKERS, {}) unless DidYouMean.const_defined?(:SPELL_CHECKERS)
