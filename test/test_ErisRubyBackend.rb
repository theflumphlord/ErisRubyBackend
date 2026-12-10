# frozen_string_literal: true

require "test_helper"

class TestErisRubyBackend < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::ErisRubyBackend::VERSION
  end

  def test_it_does_something_useful
    begin
      s = ErisRubyBackend.new_server(8899)
      s.run_server(8899)
      s.kill_server
    rescue StandardError => e
      assert false
    end
  end
end
