$:.push File.expand_path("../lib", __FILE__)
require "bitclust/version"

Gem::Specification.new do |s|
  s.name        = "bitclust-dev"
  s.version     = BitClust::VERSION
  s.authors     = ["https://github.com/rurema"]
  s.email       = [""]
  s.homepage    = "https://docs.ruby-lang.org/ja/"
  s.licenses    = ["Ruby"]
  s.summary     = %Q!BitClust is a rurema document processor.!
  s.description =<<EOD
Rurema is a Japanese ruby documentation project, and
bitclust is a rurema document processor.
This is tools for Rurema developpers.
EOD

  s.metadata = {
    "bug_tracker_uri"   => "https://github.com/rurema/bitclust/issues",
    "documentation_uri" => "https://github.com/rurema/bitclust/blob/master/doc/usage.md",
    "homepage_uri"      => s.homepage,
    "source_code_uri"   => "https://github.com/rurema/bitclust",
    "github_repo"       => "https://github.com/rurema/bitclust",
  }

  s.executables   = %w[forall-ruby.rb gencatalog.rb md-db-check.rb md-tree-check.rb]
  s.files         = s.executables.map {|v| "tools/#{v}" }
  s.require_paths = ["lib"]
  s.bindir        = "tools"

  s.add_runtime_dependency "bitclust-core", "= #{BitClust::VERSION}"
end
