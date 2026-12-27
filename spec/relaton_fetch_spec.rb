# frozen_string_literal: true

require "relaton-fetch"

RSpec.describe "relaton-fetch" do
  it "resolves the sae dataset with the bundled relaton" do
    expect(Relaton::Fetch::Registry.fetch!("sae"))
      .to eq Relaton::Fetch::Adapters::Sae
  end
end
