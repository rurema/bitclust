$:.push File.expand_path("../lib", __FILE__)
require "bitclust/version"

Gem::Specification.new do |s|
  s.name        = "bitclust-core"
  s.version     = BitClust::VERSION
  s.authors     = ["https://github.com/rurema"]
  s.email       = [""]
  s.homepage    = "https://docs.ruby-lang.org/ja/"
  s.licenses    = ["Ruby", "LGPL-2.1-only", "MIT"]
  s.summary     = %Q!BitClust is a rurema document processor.!
  s.description =<<EOD
Rurema is a Japanese ruby documentation project, and
bitclust is a rurema document processor.
EOD

  s.metadata = {
    "bug_tracker_uri"   => "https://github.com/rurema/bitclust/issues",
    "documentation_uri" => "https://github.com/rurema/bitclust/blob/master/doc/usage.md",
    "homepage_uri"      => s.homepage,
    "source_code_uri"   => "https://github.com/rurema/bitclust",
    "github_repo"       => "https://github.com/rurema/bitclust",
  }

  s.files         = Dir["ChangeLog", "Gemfile", "README.md", "Rakefile", "bitclust.gemspec",
                        "data/**/*", "lib/**/*.rb", "theme/**/*"].reject {|f| f =~ /.*~/ }
  s.test_files    = Dir["test/**/*.rb"].reject {|f| f =~ /.*~/ }
  s.executables   = ["bitclust"]
  s.require_paths = ["lib"]

  s.add_development_dependency "test-unit", ">= 2.3.0"
  s.add_development_dependency "test-unit-notify"
  s.add_development_dependency "test-unit-rr"
  # test/test_epub_generator.rb が contents.opf / 生成 XHTML の整形式検証に使う
  s.add_development_dependency "rexml"
  s.add_runtime_dependency "rack"
  s.add_runtime_dependency "rouge"
  s.add_runtime_dependency "progressbar", ">= 1.9.0", "< 2.0"
  s.add_runtime_dependency "webrick"
  s.add_runtime_dependency "drb"
  s.add_runtime_dependency "nkf"
  s.add_runtime_dependency "json"
  # rbssig サブコマンド(RBS シグネチャの取り込み)が使う。描画側は
  # 使わないので、閲覧だけなら無くても動くが依存としては通常どおり宣言する
  s.add_runtime_dependency "rbs", ">= 3.10"
end
