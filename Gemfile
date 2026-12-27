# frozen_string_literal: true

source "https://rubygems.org"

# The SAE flavor lives in the combined `relaton` gem. Use git main, not a
# release, while the producer gem below comes from git main: it loads all its
# adapters on each run, and `Relaton::Api` (relaton/relaton#958) is in no
# release up to 3.1.68.
gem "relaton", git: "https://github.com/relaton/relaton.git", branch: "main"

# relaton-fetch is the producer side: the shared crawler.yml runs
# `bundle exec relaton-fetch <dataset>` while this Gemfile names the gem,
# instead of `bundle exec ruby crawler.rb`. To roll back, delete
# this comment and the gem line: the workflow greps this file for the gem name.
gem "relaton-fetch", git: "https://github.com/relaton/relaton-fetch.git", branch: "main"

# relaton's gemspec floors pubid at ~> 2.0.9; pin it here too. An older pubid
# writes index-v2 rows without the month, part and revision, and the consumer
# cannot read them. Verify with `bundle list | grep pubid`.
gem "pubid", "~> 2.0", ">= 2.0.9"

# Pin psych: 5.3.0 breaks the YAML round-trip that check_data.rb depends on
# (key ordering / quoting). Same pin as relaton-data-adobe and -oiml.
gem "psych", "~> 5.2.6"

# check_data.rb prints a line diff on a round-trip mismatch. Declared here,
# not left to a transitive dependency of relaton.
gem "diff-lcs", "~> 1.5"

gem "rake", "~> 13.0"

group :test do
  gem "rspec", "~> 3.13"
end
