From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Thu, 09 Jan 2020 17:07:52 +0000
Message-ID: <77149.c572659099@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-572659099
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of `nix-review pr 77149 --package-regex 'rubyPackages_2_7.*'`:
```
[255 built (1 failed), 351 copied (605.2 MiB), 195.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/77149
```
8 packages failed to build:
```
rubyPackages_2_7.atk rubyPackages_2_7.cairo-gobject rubyPackages_2_7.gdk_pixbuf2 rubyPackages_2_7.gio2 rubyPackages_2_7.glib2 rubyPackages_2_7.gobject-introspection rubyPackages_2_7.gtk2 rubyPackages_2_7.pango
```
245 packages built:
```
rubyPackages_2_7.CFPropertyList rubyPackages_2_7.RubyInline rubyPackages_2_7.ZenTest rubyPackages_2_7.actionmailer rubyPackages_2_7.actionpack rubyPackages_2_7.actionview rubyPackages_2_7.activejob rubyPackages_2_7.activemodel rubyPackages_2_7.activerecord rubyPackages_2_7.activesupport rubyPackages_2_7.addressable rubyPackages_2_7.arel rubyPackages_2_7.ast rubyPackages_2_7.atomos rubyPackages_2_7.awesome_print rubyPackages_2_7.bacon rubyPackages_2_7.builder rubyPackages_2_7.byebug rubyPackages_2_7.cairo rubyPackages_2_7.camping rubyPackages_2_7.charlock_holmes rubyPackages_2_7.claide rubyPackages_2_7.clamp rubyPackages_2_7.cld3 rubyPackages_2_7.cocoapods rubyPackages_2_7.cocoapods-acknowledgements rubyPackages_2_7.cocoapods-art rubyPackages_2_7.cocoapods-bin rubyPackages_2_7.cocoapods-browser rubyPackages_2_7.cocoapods-bugsnag rubyPackages_2_7.cocoapods-check rubyPackages_2_7.cocoapods-clean rubyPackages_2_7.cocoapods-clean_build_phases_scripts rubyPackages_2_7.cocoapods-core rubyPackages_2_7.cocoapods-coverage rubyPackages_2_7.cocoapods-deintegrate rubyPackages_2_7.cocoapods-dependencies rubyPackages_2_7.cocoapods-deploy rubyPackages_2_7.cocoapods-disable-podfile-validations rubyPackages_2_7.cocoapods-downloader rubyPackages_2_7.cocoapods-expert-difficulty rubyPackages_2_7.cocoapods-fix-react-native rubyPackages_2_7.cocoapods-generate rubyPackages_2_7.cocoapods-git_url_rewriter rubyPackages_2_7.cocoapods-keys rubyPackages_2_7.cocoapods-no-dev-schemes rubyPackages_2_7.cocoapods-open rubyPackages_2_7.cocoapods-packager rubyPackages_2_7.cocoapods-packager-pro rubyPackages_2_7.cocoapods-playgrounds rubyPackages_2_7.cocoapods-plugins rubyPackages_2_7.cocoapods-prune-localizations rubyPackages_2_7.cocoapods-rome rubyPackages_2_7.cocoapods-search rubyPackages_2_7.cocoapods-sorted-search rubyPackages_2_7.cocoapods-static-swift-framework rubyPackages_2_7.cocoapods-stats rubyPackages_2_7.cocoapods-tdfire-binary rubyPackages_2_7.cocoapods-testing rubyPackages_2_7.cocoapods-trunk rubyPackages_2_7.cocoapods-try rubyPackages_2_7.cocoapods-try-release-fix rubyPackages_2_7.cocoapods-update-if-you-dare rubyPackages_2_7.cocoapods-whitelist rubyPackages_2_7.cocoapods-wholemodule rubyPackages_2_7.coderay rubyPackages_2_7.colorator rubyPackages_2_7.colored2 rubyPackages_2_7.concurrent-ruby rubyPackages_2_7.crass rubyPackages_2_7.curb rubyPackages_2_7.curses rubyPackages_2_7.daemons rubyPackages_2_7.data_objects rubyPackages_2_7.dep-selector-libgecode rubyPackages_2_7.diff-lcs rubyPackages_2_7.digest-sha3 rubyPackages_2_7.do_sqlite3 rubyPackages_2_7.docile rubyPackages_2_7.domain_name rubyPackages_2_7.dotenv rubyPackages_2_7.em-websocket rubyPackages_2_7.erubis rubyPackages_2_7.escape rubyPackages_2_7.ethon rubyPackages_2_7.eventmachine rubyPackages_2_7.excon rubyPackages_2_7.faraday rubyPackages_2_7.ffi rubyPackages_2_7.ffi-compiler rubyPackages_2_7.ffi-rzmq-core rubyPackages_2_7.fog-core rubyPackages_2_7.fog-dnsimple rubyPackages_2_7.fog-json rubyPackages_2_7.formatador rubyPackages_2_7.forwardable-extended rubyPackages_2_7.fourflusher rubyPackages_2_7.fuzzy_match rubyPackages_2_7.gh_inspector rubyPackages_2_7.gitlab-markup rubyPackages_2_7.globalid rubyPackages_2_7.gpgme rubyPackages_2_7.hashie rubyPackages_2_7.highline rubyPackages_2_7.hike rubyPackages_2_7.hitimes rubyPackages_2_7.hpricot rubyPackages_2_7.http-accept rubyPackages_2_7.http-cookie rubyPackages_2_7.httpclient rubyPackages_2_7.i18n rubyPackages_2_7.iconv rubyPackages_2_7.idn-ruby rubyPackages_2_7.jaro_winkler rubyPackages_2_7.jbuilder rubyPackages_2_7.jekyll rubyPackages_2_7.jekyll-sass-converter rubyPackages_2_7.jekyll-watch rubyPackages_2_7.jmespath rubyPackages_2_7.json rubyPackages_2_7.jwt rubyPackages_2_7.kramdown rubyPackages_2_7.kramdown-parser-gfm rubyPackages_2_7.libv8 rubyPackages_2_7.libxml-ruby rubyPackages_2_7.liquid rubyPackages_2_7.listen rubyPackages_2_7.loofah rubyPackages_2_7.mab rubyPackages_2_7.magic rubyPackages_2_7.mail rubyPackages_2_7.markaby rubyPackages_2_7.mercenary rubyPackages_2_7.method_source rubyPackages_2_7.mime-types rubyPackages_2_7.mime-types-data rubyPackages_2_7.mini_magick rubyPackages_2_7.mini_mime rubyPackages_2_7.mini_portile2 rubyPackages_2_7.minitest rubyPackages_2_7.molinillo rubyPackages_2_7.msgpack rubyPackages_2_7.multi_json rubyPackages_2_7.multipart-post rubyPackages_2_7.mysql2 rubyPackages_2_7.nanaimo rubyPackages_2_7.nap rubyPackages_2_7.native-package-installer rubyPackages_2_7.ncursesw rubyPackages_2_7.net-scp rubyPackages_2_7.net-ssh rubyPackages_2_7.netrc rubyPackages_2_7.nio4r rubyPackages_2_7.nokogiri rubyPackages_2_7.opus-ruby rubyPackages_2_7.osx_keychain rubyPackages_2_7.ovirt-engine-sdk rubyPackages_2_7.parallel rubyPackages_2_7.parser rubyPackages_2_7.pathutil rubyPackages_2_7.patron rubyPackages_2_7.pcaprub rubyPackages_2_7.pg rubyPackages_2_7.pkg-config rubyPackages_2_7.polyglot rubyPackages_2_7.pry rubyPackages_2_7.pry-byebug rubyPackages_2_7.pry-doc rubyPackages_2_7.public_suffix rubyPackages_2_7.puma rubyPackages_2_7.rack rubyPackages_2_7.rack-protection rubyPackages_2_7.rack-test rubyPackages_2_7.rails rubyPackages_2_7.rails-deprecated_sanitizer rubyPackages_2_7.rails-dom-testing rubyPackages_2_7.rails-html-sanitizer rubyPackages_2_7.railties rubyPackages_2_7.rainbow rubyPackages_2_7.rake rubyPackages_2_7.rb-fsevent rubyPackages_2_7.rb-inotify rubyPackages_2_7.rb-readline rubyPackages_2_7.rbnacl rubyPackages_2_7.re2 rubyPackages_2_7.redcarpet rubyPackages_2_7.redis rubyPackages_2_7.redis-rack rubyPackages_2_7.redis-store rubyPackages_2_7.ref rubyPackages_2_7.rest-client rubyPackages_2_7.rmagick rubyPackages_2_7.rouge rubyPackages_2_7.rpam2 rubyPackages_2_7.rspec rubyPackages_2_7.rspec-core rubyPackages_2_7.rspec-expectations rubyPackages_2_7.rspec-mocks rubyPackages_2_7.rspec-support rubyPackages_2_7.rubocop rubyPackages_2_7.rubocop-performance rubyPackages_2_7.ruby-graphviz rubyPackages_2_7.ruby-libvirt rubyPackages_2_7.ruby-lxc rubyPackages_2_7.ruby-macho rubyPackages_2_7.ruby-progressbar rubyPackages_2_7.ruby-terminfo rubyPackages_2_7.ruby-vips rubyPackages_2_7.ruby_dep rubyPackages_2_7.rubyzip rubyPackages_2_7.rugged rubyPackages_2_7.safe_yaml rubyPackages_2_7.sassc rubyPackages_2_7.scrypt rubyPackages_2_7.semian rubyPackages_2_7.sequel rubyPackages_2_7.sequel_pg rubyPackages_2_7.simplecov rubyPackages_2_7.simplecov-html rubyPackages_2_7.sinatra rubyPackages_2_7.slather rubyPackages_2_7.slop rubyPackages_2_7.snappy rubyPackages_2_7.sprockets rubyPackages_2_7.sprockets-rails rubyPackages_2_7.sqlite3 rubyPackages_2_7.taglib-ruby rubyPackages_2_7.terminal-table rubyPackages_2_7.thor rubyPackages_2_7.thread_safe rubyPackages_2_7.thrift rubyPackages_2_7.tilt rubyPackages_2_7.tiny_tds rubyPackages_2_7.treetop rubyPackages_2_7.typhoeus rubyPackages_2_7.tzinfo rubyPackages_2_7.unf rubyPackages_2_7.unf_ext rubyPackages_2_7.unicode-display_width rubyPackages_2_7.uuid4r rubyPackages_2_7.whois rubyPackages_2_7.xcodeproj rubyPackages_2_7.xctasks rubyPackages_2_7.yard rubyPackages_2_7.zookeeper
```
Seems that `rubyPackages_2_7.glib2` fails to build:

build failure
```
builder for '/nix/store/myijs4b6fjvdg6bz86ndwmvvywzmm5if-ruby2.7.0-glib2-3.3.7.drv' failed with exit code 1; last 10 log lines:
        |                              ^~~~~~
  cc1: warning: unrecognized command line option '-Wno-self-assign'
  cc1: warning: unrecognized command line option '-Wno-parentheses-equality'
  cc1: warning: unrecognized command line option '-Wno-constant-logical-operand'
  make: *** [Makefile:244: glib-enum-types.o] Error 1

  make failed, exit code 2

  Gem files will remain installed in /nix/store/dv588hh3pijbhmda5b48rr4v83df08ab-ruby2.7.0-glib2-3.3.7/lib/ruby/gems/2.7.0/gems/glib2-3.3.7 for inspection.
  Results logged to /nix/store/dv588hh3pijbhmda5b48rr4v83df08ab-ruby2.7.0-glib2-3.3.7/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/glib2-3.3.7/gem_make.out
```
[`gem_make.out`](https://gist.github.com/b21d05d55b4566a88f7027b6b56a18d5)

---

Didn't try to build other packages, as it would take a *long* time.
