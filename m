From: "karltk" <karltk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby-bundler is broken in the nixos-14.04 and nixpkgs-unstable channels
Date: Tue, 05 Aug 2014 17:56:07 +0000
Message-ID: <3472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3472
X-GitHub-Login: karltk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nix-env -i ruby-bundler

installing `ruby-bundler-1.3.5'
these derivations will be built:
  /nix/store/521xqv1pxyyvls4dj7y14nhm0lk0w13a-ruby-bundler-1.3.5.drv
building path(s)`/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5'
[pbuilding /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5
[punpacking sources
[q[ppatching sources
[q[pconfiguring
[q[pbuilding
no Makefile, doing nothing
[q[pinstalling
mkdir: created directory '/tmp/nix-build-ruby-bundler-1.3.5.drv-2/home'
Installing gem bundler-1.3.5
Using local gem /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/cache/bundler-1.3.5.gem
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.gitignore
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.rspec
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.travis.yml
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CHANGELOG.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CONTRIBUTE.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CONTRIBUTING.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/ISSUES.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/LICENSE.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/README.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/Rakefile
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/UPGRADING.md
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle_ruby
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bundler.gemspec
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/capistrano.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/cli.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/definition.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dep_proxy.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dependency.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/deployment.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/deprecate.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dsl.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/endpoint_specification.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/env.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/environment.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/fetcher.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/friendly_errors.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_helper.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_helpers.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_installer.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_path_manipulation.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_tasks.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/graph.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/index.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/injector.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/installer.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/lazy_specification.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/lockfile_parser.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/match_platform.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/psyched_yaml.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/remote_specification.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/resolver.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ruby_dsl.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ruby_version.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/rubygems_ext.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/rubygems_integration.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/runtime.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/settings.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/setup.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/shared_helpers.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/similarity_detector.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/git.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/git/git_proxy.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/path.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/path/installer.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/rubygems.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/spec_set.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/.document
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/AddTrustExternalCARoot.pem
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/Entrust_net-Secure-Server-Certification-Authority.pem
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/GeoTrust_Global_CA.pem
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/VerisignClass3PublicPrimaryCertificationAuthority-G2.pem
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Executable
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Executable.standalone
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Gemfile
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/.travis.yml.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/Gemfile.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/LICENSE.txt.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/README.md.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/Rakefile.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/bin/newgem.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/gitignore.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/lib/newgem.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/lib/newgem/version.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/newgem.gemspec.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/rspec.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/spec/newgem_spec.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/spec/spec_helper.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/test/minitest_helper.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/test/test_newgem.rb.tt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ui.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/.document
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/faster.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/persistent.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/persistent/ssl_reuse.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/create_file.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/create_link.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/directory.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/empty_directory.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/file_manipulation.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/inject_into_file.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/base.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/dir_escape.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/file_binary_read.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/hash_with_indifferent_access.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/ordered_hash.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/error.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/group.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/invocation.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/argument.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/arguments.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/option.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/options.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/rake_compat.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/runner.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/basic.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/color.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/html.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/task.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/util.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/version.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendored_persistent.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendored_thor.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/version.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vlad.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-config.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-exec.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-install.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-package.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-platform.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-update.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/gemfile.5.ronn
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/index.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/bundler_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/cli_rspec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/definition_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/dsl_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/gem_helper_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/psyched_yaml_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/source_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/gems_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/git_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/path_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/platform_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/deploy_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/c_ext_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/dependency_api_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/env_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/flex_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/groups_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/packed_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/platform_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/post_install_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/resolving_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/simple_case_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/standalone_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/sudo_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/win32_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gemspec_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/git_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/invalid_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/path_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/post_bundle_message_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/security_policy_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/upgrade_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/integration/inject.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/lock/git_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/lock/lockfile_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/binstubs_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/bundle_ruby_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/check_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/clean_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/config_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/console_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/exec_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/ext_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/help_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/init_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/licenses_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/newgem_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/open_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/outdated_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/platform_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/show_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/quality_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/realworld/dependency_api_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/realworld/edgecases_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/resolver/basic_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/resolver/platform_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/executable_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/load_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/platform_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/require_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/setup_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/with_clean_env_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/spec_helper.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endopint_marshal_fail_basic_authentication.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_500.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_api_missing.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_basic_authentication.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_creds_diff_host.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_extra.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_extra_missing.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_fallback.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_marshal_fail.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_redirect.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_timeout.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/builders.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/fakeweb/rack-1.0.0.marshal
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/fakeweb/windows.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/helpers.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/indexes.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/matchers.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/path.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/platforms.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/ruby_ext.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/rubygems_ext.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/rubygems_hax/platform.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/sudo.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/gems_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/git_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/source_spec.rb
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-config
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-config.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-exec
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-exec.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-install
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-install.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-package
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-package.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-platform
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-platform.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-update
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-update.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/gemfile.5
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/gemfile.5.txt
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin/bundle
Successfully installed bundler-1.3.5
1 gem installed
Installing ri documentation for bundler-1.3.5...
rdoc --ri --op /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri lib --title bundler-1.3.5 Documentation --quiet
Installing RDoc documentation for bundler-1.3.5...
rdoc --op /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc lib --title bundler-1.3.5 Documentation --quiet
removed '/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/cache/bundler-1.3.5.gem'
removed directory: '/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/cache'
rm: missing operand
Try 'rm --help' for more information.
[q[ppost-installation fixup
gzipping man pages
[pstripping (with flags -S) in  /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib  /nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CONTRIBUTING.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/ISSUES.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle_ruby: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.rspec: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/setup_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/require_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/with_clean_env_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/load_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/platform_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/runtime/executable_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/path_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/git_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/upgrade_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/security_policy_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gemspec_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/groups_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/win32_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/flex_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/dependency_api_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/sudo_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/packed_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/post_install_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/c_ext_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/resolving_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/platform_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/standalone_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/env_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/gems/simple_case_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/invalid_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/deploy_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/install/post_bundle_message_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/definition_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/source_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/gem_helper_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/dsl_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/cli_rspec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/bundler_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/bundler/psyched_yaml_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/integration/inject.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/spec_helper.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/resolver/platform_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/resolver/basic_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/lock/git_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/lock/lockfile_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/git_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/gems_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/update/source_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/realworld/dependency_api_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/realworld/edgecases_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/clean_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/init_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/open_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/exec_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/binstubs_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/help_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/licenses_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/newgem_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/bundle_ruby_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/platform_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/ext_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/config_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/show_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/check_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/outdated_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/other/console_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/path_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/git_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/gems_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/cache/platform_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/platforms.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/helpers.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/rubygems_hax/platform.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/builders.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endopint_marshal_fail_basic_authentication.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_500.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_extra.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_redirect.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_timeout.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_marshal_fail.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_creds_diff_host.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_fallback.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_api_missing.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_basic_authentication.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/artifice/endpoint_extra_missing.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/ruby_ext.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/rubygems_ext.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/fakeweb/windows.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/fakeweb/rack-1.0.0.marshal: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/path.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/sudo.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/matchers.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/support/indexes.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/spec/quality_spec.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/UPGRADING.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CHANGELOG.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/README.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/LICENSE.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.gitignore: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-package.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/index.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-install.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-exec.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/gemfile.5.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-update.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-config.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/man/bundle-platform.ronn: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bundler.gemspec: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/CONTRIBUTE.md: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/Rakefile: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/.travis.yml: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/cli.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/capistrano.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/similarity_detector.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/match_platform.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dependency.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/injector.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/env.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Executable: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Gemfile: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/gitignore.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/LICENSE.txt.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/Rakefile.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/bin/newgem.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/Gemfile.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/spec/spec_helper.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/spec/newgem_spec.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/newgem.gemspec.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/test/minitest_helper.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/test/test_newgem.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/.travis.yml.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/rspec.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/README.md.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/lib/newgem/version.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/newgem/lib/newgem.rb.tt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Executable.standalone: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/fetcher.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_helpers.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/remote_specification.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/deprecate.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/setup.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_tasks.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/definition.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/runner.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/rake_compat.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/group.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/color.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/basic.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell/html.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/shell.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/error.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/invocation.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/argument.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/option.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/options.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser/arguments.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/util.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/base.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/ordered_hash.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/file_binary_read.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/core_ext/hash_with_indifferent_access.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/version.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/file_manipulation.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/directory.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/inject_into_file.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/empty_directory.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/create_file.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/actions/create_link.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/task.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/thor/parser.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/faster.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/persistent.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendor/net/http/persistent/ssl_reuse.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/rubygems_ext.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/lazy_specification.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/graph.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/lockfile_parser.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/index.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/git/git_proxy.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/rubygems.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/git.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/path.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/source/path/installer.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/installer.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/resolver.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-exec.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-config: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-package: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-platform.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-update.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-update: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-exec: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-install.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-install: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-package.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-platform: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle-config.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/gemfile.5.txt: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/bundle: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/man/gemfile.5: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vlad.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/version.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dsl.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/VerisignClass3PublicPrimaryCertificationAuthority-G2.pem: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/GeoTrust_Global_CA.pem: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/.document: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/Entrust_net-Secure-Server-Certification-Authority.pem: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ssl_certs/AddTrustExternalCARoot.pem: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/endpoint_specification.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/rubygems_integration.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ruby_version.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_path_manipulation.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/shared_helpers.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/spec_set.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/deployment.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/psyched_yaml.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_helper.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/settings.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/runtime.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/gem_installer.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/dep_proxy.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ui.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendored_persistent.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/environment.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/vendored_thor.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/friendly_errors.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/ruby_dsl.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler.rb: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/specifications/bundler-1.3.5.gemspec: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/js/jquery.js: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/js/quicksearch.js: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/js/thickbox-compressed.js: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/js/darkfish.js: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Gem/Requirement.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Gem/Specification.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Gem/Dependency.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Gem/Platform.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Object.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/wrench.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/plugin.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/brick_link.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/page_green.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/zoom.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/date.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/brick.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/bullet_toggle_minus.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/macFFBgHack.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/page_white_width.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/find.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/loadingAnimation.gif: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/bug.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/ruby.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/bullet_black.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/bullet_toggle_plus.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/tag_green.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/wrench_orange.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/page_white_text.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/images/package.png: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/HTTPError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/LockfileParser.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Environment.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubyDsl.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemfileError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/LazySpecification.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/SimilarityDetector.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/MatchPlatform.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemHelper.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubyVersionMismatch.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubyVersion.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemNotFound.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Dsl.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Deprecate.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/SpecSet.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Runtime.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/ProductionError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/InstallHookError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Index.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/UI.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/UI/Shell.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/UI/RGProxy.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/VersionConflict.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Fetcher/CertificateFailureError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Fetcher/SSLError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Fetcher/FallbackError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Resolver.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Definition.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/SystemRubyVersion.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Ancient.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Gem/SourceIndex.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Future.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Transitional.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Gem.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Modern.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/Legacy.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration/AlmostModern.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Graph/GraphVizClient.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemHelpers.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Env.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemspecError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/InstallError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/DeprecatedError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/EndpointSpecification.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/MarshalError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GitError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/SecurityError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source/Git.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source/Git/GitProxy.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source/Rubygems.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source/Path.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source/Path/Installer.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/InvalidOption.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/CLI.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Dependency.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RubygemsIntegration.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/BundlerError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/PathError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Source.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Fetcher.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Injector.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Installer.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Resolver/SpecGroup.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemfileNotFound.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/GemInstaller.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/RemoteSpecification.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/DepProxy.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Deployment.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Graph.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/SharedHelpers.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/LockfileError.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/InvalidSpecSet.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler/Settings.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/index.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/rdoc.css: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Bundler.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/Gem.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/graph_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/installer_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/capistrano_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/rubygems_ext_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/env_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/gem_tasks_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/similarity_detector_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/index_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/rubygems_integration_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/runtime_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/templates/Gemfile.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/templates/Executable.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/friendly_errors_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/remote_specification_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/psyched_yaml_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/vlad_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/dependency_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/cli_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/version_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/dep_proxy_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source/git/git_proxy_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source/git_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source/path_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source/path/installer_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source/rubygems_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/definition_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/gem_installer_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-config_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-platform.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-exec_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-install.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-update.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-exec.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-platform_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-package_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-package.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/gemfile_5_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-config.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-update_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/man/bundle-install_txt.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/ui_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/deployment_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/match_platform_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/ruby_dsl_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/gem_helper_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/ruby_version_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/deprecate_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/vendored_thor_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/injector_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/setup_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/settings_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/source_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/lockfile_parser_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/spec_set_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/resolver_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/environment_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/shared_helpers_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/gem_helpers_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/dsl_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/vendored_persistent_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/gem_path_manipulation_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/lazy_specification_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/fetcher_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler/endpoint_specification_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/rdoc/lib/bundler_rb.html: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/cdesc-Gem.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/gem_dir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/rg_full_gem_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/loaded_from-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/to_gemfile-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/rg_loaded_from-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/location-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/required_by-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/nondevelopment_dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/load_paths-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/git_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/groups-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/relative_loaded_from-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/full_gem_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Specification/cdesc-Specification.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/matches_spec%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/encode_with-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/cdesc-Dependency.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/required_by-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/groups-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/requirement-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Dependency/to_yaml_properties-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Platform/hash-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Platform/cdesc-Platform.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Requirement/cdesc-Requirement.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Gem/Requirement/none%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Deployment/cdesc-Deployment.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Deployment/define_task-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/default_gemfile-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/cdesc-SystemRubyVersion.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/gem_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/engine-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SystemRubyVersion/engine_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/sources-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/cdesc-LockfileParser.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileParser/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DeprecatedError/cdesc-DeprecatedError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/cache-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SharedHelpers/cdesc-SharedHelpers.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SharedHelpers/in_bundle%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SharedHelpers/default_gemfile-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SharedHelpers/default_lockfile-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SharedHelpers/gem_loaded-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/MarshalError/cdesc-MarshalError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/PathError/cdesc-PathError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/%5b%5d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/set_global-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/delete-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/locations-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/all-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/set_local-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/%5b%5d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/allow_sudo%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/without-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/without%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/cdesc-Settings.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/pretty_values_for-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/ignore_config%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Settings/local_overrides-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/exec-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/config-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/help-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/check-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/show-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/source_root-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/licenses-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/viz-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/console-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/package-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/open-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/clean-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/update-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/inject-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/cdesc-CLI.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/init-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/binstubs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/outdated-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/env-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/CLI/install-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/definition-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SimilarityDetector/levenshtein_distance-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SimilarityDetector/similar_word_list-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SimilarityDetector/cdesc-SimilarityDetector.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SimilarityDetector/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SimilarityDetector/similar_words-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemNotFound/cdesc-GemNotFound.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/ui-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/**swap**-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/fetch_platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/full_name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/cdesc-RemoteSpecification.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RemoteSpecification/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/cdesc-Bundler.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/ProductionError/cdesc-ProductionError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/InvalidOption/cdesc-InvalidOption.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/clean_system-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/VersionConflict/conflicts-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/VersionConflict/cdesc-VersionConflict.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/VersionConflict/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/current_dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/root-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/requested_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/update-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/cdesc-Environment.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Environment/inspect-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Deprecate/skip_during-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Deprecate/cdesc-Deprecate.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/InvalidSpecSet/cdesc-InvalidSpecSet.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/dependencies_for-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/setup_environment-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/cdesc-Runtime.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/setup-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/require-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/clean-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Runtime/prune_cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/warn-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/confirm-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/debug%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/shell-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/warn-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/quiet%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/confirm-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/debug%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/info-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/level%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/level-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/debug-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/ask-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/trace-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/silence-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/cdesc-Shell.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/Shell/error-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/info-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/cdesc-UI.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/debug-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/ask-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/trace-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/error-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/RGProxy/cdesc-RGProxy.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/RGProxy/say-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/UI/RGProxy/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/diff-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/cdesc-RubyVersion.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/engine-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersion/engine_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/ruby_scope-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemfileError/cdesc-GemfileError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/SSLError/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/SSLError/cdesc-SSLError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/disable_endpoint-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/FallbackError/cdesc-FallbackError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/fetch-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/CertificateFailureError/cdesc-CertificateFailureError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/CertificateFailureError/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/fetch_remote_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/cdesc-Fetcher.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/download_gem_from_uri-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/inspect-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/fetch_spec-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Fetcher/use_api-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/home-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/specs_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/configure-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/require-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/backport_base_dir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/replace_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/stub_source_index170-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/build_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/backport_yaml_initialize-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/backport_cache_file-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/fetch_prerelease_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Legacy/cdesc-Legacy.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Legacy/all_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Legacy/stub_rubygems-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Legacy/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Legacy/find_name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/gem_dir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/security_policies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/read_binary-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Gem/cdesc-Gem.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Gem/SourceIndex/cdesc-SourceIndex.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Transitional/cdesc-Transitional.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Transitional/stub_rubygems-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/sources-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/inflate-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/gem_from_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Modern/all_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Modern/stub_rubygems-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Modern/cdesc-Modern.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Modern/find_name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Ancient/cdesc-Ancient.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Ancient/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/AlmostModern/cdesc-AlmostModern.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/AlmostModern/preserve_paths-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/ruby_engine-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/with_build_args-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/replace_bin_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/reverse_rubygems_kernel_mixin-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/configuration-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/marshal_spec_dir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/fetch_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/replace_entrypoints-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/gem_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/user_home-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/replace_refresh-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/fetch_all_remote_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/bin_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/backport_spec_file-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/preserve_paths-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/spec_from_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/build_args-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/build_args%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/build-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/loaded_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/mark_loaded-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/stub_source_index137-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/backport_segment_generation-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/gem_bindir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/sources%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/refresh-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/ui%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/clear_paths-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/download_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/cdesc-RubygemsIntegration.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/gem_from_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/all_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/fetch_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/fetch_all_remote_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/stub_rubygems-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/build-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/cdesc-Future.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubygemsIntegration/Future/find_name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/output_format-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/output_file-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/cdesc-Graph.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/viz-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/edge_options-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/GraphVizClient/g-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/GraphVizClient/cdesc-GraphVizClient.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/GraphVizClient/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/GraphVizClient/run-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/relations-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/groups-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Graph/node_options-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/bindir-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/require_paths-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/**swap**-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/post_install_message-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/fetch_platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/executables-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/_local_specification-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/cdesc-EndpointSpecification.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/EndpointSpecification/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemInstaller/cdesc-GemInstaller.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemInstaller/check_executable_overwrite-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/BundlerError/cdesc-BundlerError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/BundlerError/status_code-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/install_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/with_friendly_errors-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyVersionMismatch/cdesc-RubyVersionMismatch.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemspecError/cdesc-GemspecError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/load_gemspec-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelpers/generic-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelpers/cdesc-GemHelpers.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/clean_exec-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/root-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/rubygems-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/which-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/InstallHookError/cdesc-InstallHookError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/generate_bundler_executable_stubs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/post_install_messages-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/cdesc-Installer.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/install-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/install_gem_from_spec-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Installer/run-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/load_marshal-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Injector/cdesc-Injector.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Injector/inject-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Injector/inject-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Injector/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/current_dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/ruby_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/validate_ruby%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/sources-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/resolve_with_cache%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/specs_for-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/new_platform%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/resolve-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/build-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/locked_deps-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/rubygems_index-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/rubygems_remotes-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/new_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/requested_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/index-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/fixup_dependency_types%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/groups-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/ensure_equivalent_gemfile_and_lockfile-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/cdesc-Definition.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/resolve_remotely%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/missing_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Definition/removed_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/identifier-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/respond_to%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/cdesc-LazySpecification.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/full_name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/satisfies%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LazySpecification/__materialize__-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/add_source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/%5b%5d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/sources-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/cdesc-Index.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/unmet_dependency_names-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/build-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/empty%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/%3c%3c-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/size-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/use-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/search-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/each-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/inspect-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/local_search-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/initialize_copy-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Index/source_types-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/for-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/%5b%5d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/valid_for%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/cdesc-SpecSet.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/materialize-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/to_hash-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/to_a-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/%5b%5d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/merge-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SpecSet/sort%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/environment-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/clear_gemspec_cache-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/preserve_gem_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/options-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/eql%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/replace_remotes-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/dependency_names-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/cached%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/hash-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/remote%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/cdesc-Rubygems.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/add_remote-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/remotes-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/from_lock-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/caches-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/install-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Rubygems/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/options-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/eql%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/local_override%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/install_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/ref-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/cache_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/submodules-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/from_lock-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/branch-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/load_spec_files-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/contains%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/ref-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/revision-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/checkout-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/branch-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/copy_to-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/uri-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/GitProxy/cdesc-GitProxy.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/uri-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/unlock%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/cdesc-Git.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/install-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Git/app_cache_dirname-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/cdesc-Source.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/options-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/eql%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/cached%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/hash-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/remote%21-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/from_lock-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/cdesc-Path.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/Installer/cdesc-Installer.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/Installer/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/Installer/generate_bin-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/local_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/install-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Source/Path/app_cache_dirname-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/gem_platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/current_platform%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/cdesc-Dependency.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/current_env%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/groups-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/autorequire-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/should_include%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dependency/to_lock-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/eql%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/cdesc-DepProxy.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/hash-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/__platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/dep-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/type-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/%3d%3d-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/required_by-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/DepProxy/requirement-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GitError/cdesc-GitError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/load-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/setup-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/sudo-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/group-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/method_missing-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/platforms-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/git-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/gemspec-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/to_definition-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/cdesc-Dsl.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/eval_gemfile-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/dependencies-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/env-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Dsl/evaluate-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/read_file-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/bin_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/HTTPError/cdesc-HTTPError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/with_clean_env-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/settings-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/SecurityError/cdesc-SecurityError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/app_cache-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/iteration_counter-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/resolve-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/successify-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/errors-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/gems_size-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/start-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/started_at-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/resolve-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/clean_req-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/version_conflict-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/resolve_requirement-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/iteration_rate-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/debug-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/search-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/clear_search_cache-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/cdesc-Resolver.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/gem_message-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/activate_platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/cdesc-SpecGroup.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/to_specs-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/required_by-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/to_s-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/activated-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/source-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/for%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/initialize_copy-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/SpecGroup/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Resolver/error_message-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/tmp-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/MatchPlatform/match_platform-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/MatchPlatform/cdesc-MatchPlatform.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/system_bindir-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/InstallError/cdesc-InstallError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/with_original_env-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/mkdir_p-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/LockfileError/cdesc-LockfileError.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemfileNotFound/cdesc-GemfileNotFound.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyDsl/cdesc-RubyDsl.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/RubyDsl/ruby-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/requires_sudo%3f-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/user_bundle_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/app_config_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/build_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/guard_clean-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/install_tasks-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/git_push-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/committed%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/release_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/gem_push%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/spec_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/version_tag-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/gemspec-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/tag_version-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/gemspec-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/base-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/rubygem_push-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/cdesc-GemHelper.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/clean%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/perform_git_push-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/new-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/sh-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/install_gem-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/instance-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/sh_with_code-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/already_tagged%3f-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/install-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/name-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/GemHelper/built_gem_path-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/load_gemspec_uncached-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Env/report-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Env/write-i.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/Env/cdesc-Env.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/bundle_path-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Bundler/default_lockfile-c.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/cache.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/doc/bundler-1.3.5/ri/Object/cdesc-Object.ri: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin/.bundle-wrapped: File format not recognized
strip:/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin/bundle: File format not recognized
[q[ppatching ELF executables and libraries
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin/.bundle-wrapped
not an ELF executable
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/bin/bundle
not an ELF executable
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle_ruby
not an ELF executable
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle
not an ELF executable
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/lib/bundler/templates/Executable
not an ELF executable
[q[ppatching script interpreter paths
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle_ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/793w2b5hf16z1z2pymq10zxm0a0xssn4-ruby-1.9.3-p484/bin/ruby "
/nix/store/vf1ygn99i4yx9m7d711vpsfx34qvflan-ruby-bundler-1.3.5/lib/ruby/gems/1.9/gems/bundler-1.3.5/bin/bundle: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/793w2b5hf16z1z2pymq10zxm0a0xssn4-ruby-1.9.3-p484/bin/ruby "
unsupported interpreter directive "/usr/bin/env <%= Bundler.settings[:shebang] || RbConfig::CONFIG['ruby_install_name'] %>" (set dontPatchShebangs=1 and handle shebang patching yourself)
[q[q[qbuilder for `/nix/store/521xqv1pxyyvls4dj7y14nhm0lk0w13a-ruby-bundler-1.3.5.drv' failed with exit code 1
error: build of`/nix/store/521xqv1pxyyvls4dj7y14nhm0lk0w13a-ruby-bundler-1.3.5.drv' failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3472
