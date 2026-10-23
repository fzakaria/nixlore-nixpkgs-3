From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_1: init at 4.1.0
Date: Fri, 23 Oct 2026 08:36:46 +0000
Message-ID: <576805.c6360928502@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805#issuecomment-6360928502
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023083646.HMgiySILPIwjiyGhRcLumlZExbj2HOCGfZaZXep-q0Q@z>

A few packages fail to build, but ruby itself builds correctly:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576805`
Commit: `a72f5321e5b7c77a725a85a20b77daf3f8663df0`

---
### `aarch64-darwin`

  ❌ 61 packages failed to build:

- rubyPackages_4_1.byebug
- rubyPackages_4_1.cf-uaac
- rubyPackages_4_1.commonmarker
- rubyPackages_4_1.curb
- rubyPackages_4_1.digest-sha3
- rubyPackages_4_1.do_sqlite3
- rubyPackages_4_1.em-http-request
- rubyPackages_4_1.em-socksify
- rubyPackages_4_1.em-websocket
- rubyPackages_4_1.eventmachine
- rubyPackages_4_1.hpricot
- rubyPackages_4_1.github-pages
- rubyPackages_4_1.iconv
- rubyPackages_4_1.jekyll-archives
- rubyPackages_4_1.jekyll-avatar
- rubyPackages_4_1.jekyll-commonmark
- rubyPackages_4_1.jekyll-commonmark-ghpages
- rubyPackages_4_1.jekyll-default-layout
- rubyPackages_4_1.jekyll
- rubyPackages_4_1.jekyll-feed
- rubyPackages_4_1.jekyll-github-metadata
- rubyPackages_4_1.jekyll-include-cache
- rubyPackages_4_1.jekyll-mentions
- rubyPackages_4_1.jekyll-optional-front-matter
- rubyPackages_4_1.jekyll-readme-index
- rubyPackages_4_1.jekyll-redirect-from
- rubyPackages_4_1.jekyll-relative-links
- rubyPackages_4_1.jekyll-remote-theme
- rubyPackages_4_1.jekyll-seo-tag
- rubyPackages_4_1.jekyll-sitemap
- rubyPackages_4_1.jekyll-spaceship
- rubyPackages_4_1.jekyll-theme-architect
- rubyPackages_4_1.jekyll-theme-cayman
- rubyPackages_4_1.jekyll-theme-dinky
- rubyPackages_4_1.jekyll-theme-leap-day
- rubyPackages_4_1.jekyll-theme-merlot
- rubyPackages_4_1.jekyll-theme-midnight
- rubyPackages_4_1.jekyll-theme-minimal
- rubyPackages_4_1.jekyll-theme-modernist
- rubyPackages_4_1.jekyll-theme-primer
- rubyPackages_4_1.jekyll-theme-tactile
- rubyPackages_4_1.jekyll-theme-time-machine
- rubyPackages_4_1.jekyll-theme-hacker
- rubyPackages_4_1.jekyll-titles-from-headings
- rubyPackages_4_1.jemoji
- rubyPackages_4_1.jekyll-theme-slate
- rubyPackages_4_1.libxml-ruby
- rubyPackages_4_1.gpgme
- rubyPackages_4_1.minima
- rubyPackages_4_1.ncursesw
- rubyPackages_4_1.jekyll-webmention_io
- rubyPackages_4_1.patron
- rubyPackages_4_1.pcaprub
- rubyPackages_4_1.pry-byebug
- rubyPackages_4_1.jekyll-favicon
- rubyPackages_4_1.ruby-terminfo
- rubyPackages_4_1.rugged
- rubyPackages_4_1.taglib-ruby
- rubyPackages_4_1.uuid4r
- rubyPackages_4_1.zookeeper
- rubyPackages_4_1.ruby-libvirt

  ✅ 359 packages built:

- rubyPackages_4_1.CFPropertyList
- rubyPackages_4_1.actionpack
- rubyPackages_4_1.actionview
- rubyPackages_4_1.activejob
- rubyPackages_4_1.actioncable
- rubyPackages_4_1.activemodel
- rubyPackages_4_1.activerecord
- rubyPackages_4_1.activesupport
- rubyPackages_4_1.addressable
- rubyPackages_4_1.activestorage
- rubyPackages_4_1.actiontext
- rubyPackages_4_1.ansi
- rubyPackages_4_1.ast
- rubyPackages_4_1.algoliasearch
- rubyPackages_4_1.atomos
- rubyPackages_4_1.awesome_print
- rubyPackages_4_1.actionmailer
- rubyPackages_4_1.base64
- rubyPackages_4_1.benchmark
- rubyPackages_4_1.bigdecimal
- rubyPackages_4_1.bacon
- rubyPackages_4_1.backport
- rubyPackages_4_1.actionmailbox
- rubyPackages_4_1.builder
- rubyPackages_4_1.bindata
- rubyPackages_4_1.certified
- rubyPackages_4_1.cf-uaa-lib
- rubyPackages_4_1.camping
- rubyPackages_4_1.cgi
- rubyPackages_4_1.charlock_holmes
- rubyPackages_4_1.childprocess
- rubyPackages_4_1.claide
- rubyPackages_4_1.clamp
- rubyPackages_4_1.cld3
- rubyPackages_4_1.cocoapods
- rubyPackages_4_1.cocoapods-acknowledgements
- rubyPackages_4_1.cocoapods-browser
- rubyPackages_4_1.cocoapods-art
- rubyPackages_4_1.cocoapods-clean
- rubyPackages_4_1.cocoapods-core
- rubyPackages_4_1.cocoapods-clean_build_phases_scripts
- rubyPackages_4_1.cocoapods-deintegrate
- rubyPackages_4_1.cocoapods-coverage
- rubyPackages_4_1.cocoapods-deploy
- rubyPackages_4_1.cocoapods-disable-podfile-validations
- rubyPackages_4_1.cocoapods-downloader
- rubyPackages_4_1.cocoapods-expert-difficulty
- rubyPackages_4_1.cocoapods-fix-react-native
- rubyPackages_4_1.cocoapods-dependencies
- rubyPackages_4_1.cocoapods-git_url_rewriter
- rubyPackages_4_1.cocoapods-generate
- rubyPackages_4_1.cocoapods-keys
- rubyPackages_4_1.cocoapods-plugins
- rubyPackages_4_1.cocoapods-search
- rubyPackages_4_1.cocoapods-testing
- rubyPackages_4_1.cocoapods-trunk
- rubyPackages_4_1.cocoapods-try
- rubyPackages_4_1.cocoapods-try-release-fix
- rubyPackages_4_1.cocoapods-open
- rubyPackages_4_1.cocoapods-update-if-you-dare
- rubyPackages_4_1.cocoapods-wholemodule
- rubyPackages_4_1.coderay
- rubyPackages_4_1.cocoapods-whitelist
- rubyPackages_4_1.coffee-script-source
- rubyPackages_4_1.colorator
- rubyPackages_4_1.colored2
- rubyPackages_4_1.concurrent-ruby
- rubyPackages_4_1.connection_pool
- rubyPackages_4_1.cookiejar
- rubyPackages_4_1.crabstone
- rubyPackages_4_1.crass
- rubyPackages_4_1.csv
- rubyPackages_4_1.curses
- rubyPackages_4_1.daemons
- rubyPackages_4_1.data_objects
- rubyPackages_4_1.date
- rubyPackages_4_1.debug
- rubyPackages_4_1.dentaku
- rubyPackages_4_1.dep-selector-libgecode
- rubyPackages_4_1.diff-lcs
- rubyPackages_4_1.differ
- rubyPackages_4_1.dip
- rubyPackages_4_1.dnsruby
- rubyPackages_4_1.docile
- rubyPackages_4_1.domain_name
- rubyPackages_4_1.dotenv
- rubyPackages_4_1.drb
- rubyPackages_4_1.elftools
- rubyPackages_4_1.erb
- rubyPackages_4_1.erb-formatter
- rubyPackages_4_1.erubi
- rubyPackages_4_1.escape
- rubyPackages_4_1.ethon
- rubyPackages_4_1.excon
- rubyPackages_4_1.coffee-script
- rubyPackages_4_1.faraday
- rubyPackages_4_1.faraday-net_http
- rubyPackages_4_1.ffi
- rubyPackages_4_1.ffi-compiler
- rubyPackages_4_1.ffi-rzmq-core
- rubyPackages_4_1.fiddle
- rubyPackages_4_1.fog-core
- rubyPackages_4_1.fog-dnsimple
- rubyPackages_4_1.fog-json
- rubyPackages_4_1.formatador
- rubyPackages_4_1.forwardable
- rubyPackages_4_1.execjs
- rubyPackages_4_1.fourflusher
- rubyPackages_4_1.fuzzy_match
- rubyPackages_4_1.forwardable-extended
- rubyPackages_4_1.cairo
- rubyPackages_4_1.cairo-gobject
- rubyPackages_4_1.gemoji
- rubyPackages_4_1.gh_inspector
- rubyPackages_4_1.gettext
- rubyPackages_4_1.git
- rubyPackages_4_1.gio2
- rubyPackages_4_1.atk
- rubyPackages_4_1.github-pages-health-check
- rubyPackages_4_1.glib2
- rubyPackages_4_1.gitlab-markup
- rubyPackages_4_1.globalid
- rubyPackages_4_1.gobject-introspection
- rubyPackages_4_1.gtk3
- rubyPackages_4_1.haml
- rubyPackages_4_1.hashie
- rubyPackages_4_1.highline
- rubyPackages_4_1.hike
- rubyPackages_4_1.hitimes
- rubyPackages_4_1.html-pipeline
- rubyPackages_4_1.htmlbeautifier
- rubyPackages_4_1.http
- rubyPackages_4_1.http-accept
- rubyPackages_4_1.http-cookie
- rubyPackages_4_1.http-form_data
- rubyPackages_4_1.i18n
- rubyPackages_4_1.httpclient
- rubyPackages_4_1.idn-ruby
- rubyPackages_4_1.io-console
- rubyPackages_4_1.indieweb-endpoints
- rubyPackages_4_1.jaro_winkler
- rubyPackages_4_1.jbuilder
- rubyPackages_4_1.irb
- rubyPackages_4_1.jekyll-coffeescript
- rubyPackages_4_1.jekyll-gist
- rubyPackages_4_1.jekyll-paginate
- rubyPackages_4_1.jekyll-sass-converter
- rubyPackages_4_1.jekyll-swiss
- rubyPackages_4_1.gdk_pixbuf2
- rubyPackages_4_1.gdk3
- rubyPackages_4_1.jekyll-watch
- rubyPackages_4_1.jmespath
- rubyPackages_4_1.json
- rubyPackages_4_1.json-schema
- rubyPackages_4_1.json_pure
- rubyPackages_4_1.jwt
- rubyPackages_4_1.jsonpath
- rubyPackages_4_1.keystone-engine
- rubyPackages_4_1.kramdown
- rubyPackages_4_1.kramdown-parser-gfm
- rubyPackages_4_1.language_server-protocol
- rubyPackages_4_1.launchy
- rubyPackages_4_1.link-header-parser
- rubyPackages_4_1.lint_roller
- rubyPackages_4_1.liquid
- rubyPackages_4_1.listen
- rubyPackages_4_1.llhttp-ffi
- rubyPackages_4_1.locale
- rubyPackages_4_1.logger
- rubyPackages_4_1.loofah
- rubyPackages_4_1.mab
- rubyPackages_4_1.magic
- rubyPackages_4_1.mail
- rubyPackages_4_1.marcel
- rubyPackages_4_1.markaby
- rubyPackages_4_1.matrix
- rubyPackages_4_1.kramdown-rfc2629
- rubyPackages_4_1.mercenary
- rubyPackages_4_1.mime-types-data
- rubyPackages_4_1.mime-types
- rubyPackages_4_1.mini_mime
- rubyPackages_4_1.mini_portile2
- rubyPackages_4_1.minitest
- rubyPackages_4_1.molinillo
- rubyPackages_4_1.method_source
- rubyPackages_4_1.msgpack
- rubyPackages_4_1.multi_json
- rubyPackages_4_1.mutex_m
- rubyPackages_4_1.mustermann
- rubyPackages_4_1.nanaimo
- rubyPackages_4_1.mysql2
- rubyPackages_4_1.nap
- rubyPackages_4_1.native-package-installer
- rubyPackages_4_1.net-http
- rubyPackages_4_1.net-http-persistent
- rubyPackages_4_1.net-imap
- rubyPackages_4_1.net-pop
- rubyPackages_4_1.net-protocol
- rubyPackages_4_1.net-scp
- rubyPackages_4_1.net-smtp
- rubyPackages_4_1.netrc
- rubyPackages_4_1.net-ssh
- rubyPackages_4_1.nokogiri
- rubyPackages_4_1.nio4r
- rubyPackages_4_1.octokit
- rubyPackages_4_1.og-corefoundation
- rubyPackages_4_1.one_gadget
- rubyPackages_4_1.observer
- rubyPackages_4_1.openssl
- rubyPackages_4_1.optimist
- rubyPackages_4_1.os
- rubyPackages_4_1.ostruct
- rubyPackages_4_1.pandocomatic
- rubyPackages_4_1.pango
- rubyPackages_4_1.opus-ruby
- rubyPackages_4_1.paru
- rubyPackages_4_1.parallel
- rubyPackages_4_1.parser
- rubyPackages_4_1.pathutil
- rubyPackages_4_1.pastel
- rubyPackages_4_1.pg
- rubyPackages_4_1.pkg-config
- rubyPackages_4_1.pp
- rubyPackages_4_1.prettier_print
- rubyPackages_4_1.polyglot
- rubyPackages_4_1.prettyprint
- rubyPackages_4_1.prime
- rubyPackages_4_1.process_executer
- rubyPackages_4_1.prism
- rubyPackages_4_1.pry
- rubyPackages_4_1.prettier
- rubyPackages_4_1.public_suffix
- rubyPackages_4_1.psych
- rubyPackages_4_1.pry-doc
- rubyPackages_4_1.puma
- rubyPackages_4_1.racc
- rubyPackages_4_1.rack
- rubyPackages_4_1.rack-session
- rubyPackages_4_1.rack-protection
- rubyPackages_4_1.rack-test
- rubyPackages_4_1.rackup
- rubyPackages_4_1.rails-dom-testing
- rubyPackages_4_1.rails-html-sanitizer
- rubyPackages_4_1.railties
- rubyPackages_4_1.rainbow
- rubyPackages_4_1.rake
- rubyPackages_4_1.rb-fsevent
- rubyPackages_4_1.rb-inotify
- rubyPackages_4_1.rb-readline
- rubyPackages_4_1.rbnacl
- rubyPackages_4_1.rbs
- rubyPackages_4_1.rails
- rubyPackages_4_1.rchardet
- rubyPackages_4_1.rdoc
- rubyPackages_4_1.red-colors
- rubyPackages_4_1.redcarpet
- rubyPackages_4_1.redis
- rubyPackages_4_1.redis-client
- rubyPackages_4_1.re2
- rubyPackages_4_1.redis-rack
- rubyPackages_4_1.regexp_parser
- rubyPackages_4_1.pwntools
- rubyPackages_4_1.redis-store
- rubyPackages_4_1.reline
- rubyPackages_4_1.rexml
- rubyPackages_4_1.reverse_markdown
- rubyPackages_4_1.rmate
- rubyPackages_4_1.rest-client
- rubyPackages_4_1.rouge
- rubyPackages_4_1.mini_magick
- rubyPackages_4_1.rspec-core
- rubyPackages_4_1.rspec-mocks
- rubyPackages_4_1.rspec-expectations
- rubyPackages_4_1.rspec-support
- rubyPackages_4_1.rubocop-ast
- rubyPackages_4_1.ruby-graphviz
- rubyPackages_4_1.ruby-keychain
- rubyPackages_4_1.rubocop-performance
- rubyPackages_4_1.ruby-lsp
- rubyPackages_4_1.rspec
- rubyPackages_4_1.ruby-macho
- rubyPackages_4_1.ruby-progressbar
- rubyPackages_4_1.rubocop
- rubyPackages_4_1.ruby2_keywords
- rubyPackages_4_1.ruby2ruby
- rubyPackages_4_1.ruby_parser
- rubyPackages_4_1.rubyserial
- rubyPackages_4_1.rubyzip
- rubyPackages_4_1.safe_yaml
- rubyPackages_4_1.sass
- rubyPackages_4_1.sass-listen
- rubyPackages_4_1.sawyer
- rubyPackages_4_1.scrypt
- rubyPackages_4_1.sassc
- rubyPackages_4_1.securerandom
- rubyPackages_4_1.seccomp-tools
- rubyPackages_4_1.semian
- rubyPackages_4_1.sequel
- rubyPackages_4_1.sexp_processor
- rubyPackages_4_1.sequel_pg
- rubyPackages_4_1.simplecov-html
- rubyPackages_4_1.simplecov_json_formatter
- rubyPackages_4_1.simpleidn
- rubyPackages_4_1.sinatra
- rubyPackages_4_1.singleton
- rubyPackages_4_1.simplecov
- rubyPackages_4_1.slather
- rubyPackages_4_1.slop
- rubyPackages_4_1.snappy
- rubyPackages_4_1.snmp
- rubyPackages_4_1.sqlite3
- rubyPackages_4_1.standard
- rubyPackages_4_1.standard-custom
- rubyPackages_4_1.standard-performance
- rubyPackages_4_1.stringio
- rubyPackages_4_1.syntax_tree
- rubyPackages_4_1.syntax_tree-haml
- rubyPackages_4_1.syntax_tree-rbs
- rubyPackages_4_1.solargraph
- rubyPackages_4_1.temple
- rubyPackages_4_1.text
- rubyPackages_4_1.terminal-table
- rubyPackages_4_1.thor
- rubyPackages_4_1.tilt
- rubyPackages_4_1.timeout
- rubyPackages_4_1.thrift
- rubyPackages_4_1.rmagick
- rubyPackages_4_1.tiny_tds
- rubyPackages_4_1.track_open_instances
- rubyPackages_4_1.tsort
- rubyPackages_4_1.treetop
- rubyPackages_4_1.tty-color
- rubyPackages_4_1.typhoeus
- rubyPackages_4_1.tty-option
- rubyPackages_4_1.tzinfo
- rubyPackages_4_1.uglifier
- rubyPackages_4_1.tty-command
- rubyPackages_4_1.unicode-display_width
- rubyPackages_4_1.unicode-blocks
- rubyPackages_4_1.unicode-emoji
- rubyPackages_4_1.unicode-scripts
- rubyPackages_4_1.unicode-name
- rubyPackages_4_1.uri
- rubyPackages_4_1.unicode-types
- rubyPackages_4_1.useragent
- rubyPackages_4_1.webmention
- rubyPackages_4_1.webrick
- rubyPackages_4_1.websocket-driver
- rubyPackages_4_1.websocket-extensions
- rubyPackages_4_1.whois
- rubyPackages_4_1.unf_ext
- rubyPackages_4_1.xcodeproj
- rubyPackages_4_1.yard
- rubyPackages_4_1.xctasks
- rubyPackages_4_1.zeitwerk
- rubyPackages_4_1.yard-activesupport-concern
- rubyPackages_4_1.yard-solargraph
- ruby_4_1
- rubyPackages_4_1.ruby-vips

---

Error logs: `aarch64-darwin`

rubyPackages_4_1.byebug
<pre>breakpoint.c:178:25: error: unexpected type name &#x27;breakpoint_t&#x27;: expected expression
  178 |   Data_Get_Struct(self, breakpoint_t, breakpoint);
      |                         ^
breakpoint.c:194:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  194 |   Data_Get_Struct(self, breakpoint_t, breakpoint);
      |   ^
breakpoint.c:194:25: error: unexpected type name &#x27;breakpoint_t&#x27;: expected expression
  194 |   Data_Get_Struct(self, breakpoint_t, breakpoint);
      |                         ^
breakpoint.c:210:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  210 |   Data_Get_Struct(self, breakpoint_t, breakpoint);
      |   ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:251: breakpoint.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/pxpa7n40iqniw7pgyja0zxq6pwa6i8rv-ruby4.1-byebug-12.0.0/lib/ruby/gems/4.1.0/gems/byebug-12.0.0 for inspection.
Results logged to /nix/store/pxpa7n40iqniw7pgyja0zxq6pwa6i8rv-ruby4.1-byebug-12.0.0/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/byebug-12.0.0/gem_make.out</pre>

rubyPackages_4_1.commonmarker
<pre>commonmarker.c:506:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  506 |   Data_Get_Struct(self, cmark_node, node);
      |   ^
commonmarker.c:506:25: error: unexpected type name &#x27;cmark_node&#x27;: expected expression
  506 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^
commonmarker.c:519:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  519 |   Data_Get_Struct(self, cmark_node, node);
      |   ^
commonmarker.c:519:25: error: unexpected type name &#x27;cmark_node&#x27;: expected expression
  519 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
2 warnings and 20 errors generated.
make: *** [Makefile:251: commonmarker.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/dg3hl38k2ipfymwnggimkvb9d6qgx3b1-ruby4.1-commonmarker-0.23.12/lib/ruby/gems/4.1.0/gems/commonmarker-0.23.12 for inspection.
Results logged to /nix/store/dg3hl38k2ipfymwnggimkvb9d6qgx3b1-ruby4.1-commonmarker-0.23.12/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/commonmarker-0.23.12/gem_make.out</pre>

rubyPackages_4_1.curb
<pre>./curb_macros.h:53:13: note: expanded from macro &#x27;CURB_OBJECT_HGETTER&#x27;
   53 |             Data_Get_Struct(self, type, ptr);                       \
      |             ^
curb_easy.c:602:23: error: unexpected type name &#x27;ruby_curl_easy&#x27;: expected expression
  602 |   CURB_OBJECT_HGETTER(ruby_curl_easy, url);
      |                       ^
curb_easy.c:612:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  612 |   CURB_OBJECT_HGETTER(ruby_curl_easy, proxy_url);
      |   ^
./curb_macros.h:53:13: note: expanded from macro &#x27;CURB_OBJECT_HGETTER&#x27;
   53 |             Data_Get_Struct(self, type, ptr);                       \
      |             ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
2 warnings and 20 errors generated.
make: *** [Makefile:251: curb_easy.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/rif6wpwdmnnf5kzg17vxvs6slf41vw5n-ruby4.1-curb-1.2.2/lib/ruby/gems/4.1.0/gems/curb-1.2.2 for inspection.
Results logged to /nix/store/rif6wpwdmnnf5kzg17vxvs6slf41vw5n-ruby4.1-curb-1.2.2/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/curb-1.2.2/gem_make.out</pre>

rubyPackages_4_1.digest-sha3
<pre>      |         ^
sha3.c:100:24: error: unexpected type name &#x27;hashState&#x27;: expected expression
  100 |         Data_Get_Struct(self, hashState, ctx);
      |                               ^
sha3.c:108:2: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  108 |         Data_Get_Struct(self, hashState, ctx);
      |         ^
sha3.c:108:24: error: unexpected type name &#x27;hashState&#x27;: expected expression
  108 |         Data_Get_Struct(self, hashState, ctx);
      |                               ^
sha3.c:123:44: error: call to undeclared function &#x27;Data_Wrap_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  123 |         rb_ivar_set(cSHA3, rb_intern(&quot;metadata&quot;), Data_Wrap_Struct(rb_cObject, 0, 0, &amp;sha3));
      |                                                   ^
1 warning and 10 errors generated.
make: *** [Makefile:251: sha3.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/6v102s1cz82fhffnkwra7lbjcciiyvw7-ruby4.1-digest-sha3-1.0.2/lib/ruby/gems/4.1.0/gems/digest-sha3-1.0.2 for inspection.
Results logged to /nix/store/6v102s1cz82fhffnkwra7lbjcciiyvw7-ruby4.1-digest-sha3-1.0.2/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/digest-sha3-1.0.2/gem_make.out</pre>

rubyPackages_4_1.do_sqlite3
<pre>      |                                ^
do_sqlite3.c:332:5: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  332 |     Data_Get_Struct(reader_obj, sqlite3_stmt, reader);
      |     ^
do_sqlite3.c:332:33: error: unexpected type name &#x27;sqlite3_stmt&#x27;: expected expression
  332 |     Data_Get_Struct(reader_obj, sqlite3_stmt, reader);
      |                                 ^
do_sqlite3.c:356:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  356 |   Data_Get_Struct(reader, sqlite3_stmt, sqlite_reader);
      |   ^
do_sqlite3.c:356:27: error: unexpected type name &#x27;sqlite3_stmt&#x27;: expected expression
  356 |   Data_Get_Struct(reader, sqlite3_stmt, sqlite_reader);
      |                           ^
2 warnings and 12 errors generated.
make: *** [Makefile:251: do_sqlite3.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/bph6jfphxr95bygrar8b8m0kn3ydhd8n-ruby4.1-do_sqlite3-0.10.17/lib/ruby/gems/4.1.0/gems/do_sqlite3-0.10.17 for inspection.
Results logged to /nix/store/bph6jfphxr95bygrar8b8m0kn3ydhd8n-ruby4.1-do_sqlite3-0.10.17/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/do_sqlite3-0.10.17/gem_make.out</pre>

rubyPackages_4_1.eventmachine
<pre>      |         ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/cxxanyargs.hpp:641:141: note: expanded from macro &#x27;rb_define_method&#x27;
  641 | #define rb_define_method(klass, mid, func, arity)           ::ruby::backward::cxxanyargs::define_method::rb_define_method::specific&lt;arity&gt;::define(klass, mid, func)
      |                                                                                                                                             ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/cxxanyargs.hpp:513:9: note: &#x27;define&#x27; has been explicitly marked deprecated here
  513 |         RUBY_CXX_DEPRECATED(&quot;use of ANYARGS is deprecated&quot;)
      |         ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/2/attributes.h:79:35: note: expanded from macro &#x27;RUBY_CXX_DEPRECATED&#x27;
   79 | #define RUBY_CXX_DEPRECATED(mseg) RBIMPL_ATTR_DEPRECATED((mseg))
      |                                   ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/attr/deprecated.h:36:53: note: expanded from macro &#x27;RBIMPL_ATTR_DEPRECATED&#x27;
   36 | # define RBIMPL_ATTR_DEPRECATED(msg) __attribute__((__deprecated__ msg))
      |                                                     ^
4 warnings and 4 errors generated.
make: *** [Makefile:243: rubymain.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/5zwh6b4w803y4xmffilsjnnfgi72b5n0-ruby4.1-eventmachine-1.2.7/lib/ruby/gems/4.1.0/gems/eventmachine-1.2.7 for inspection.
Results logged to /nix/store/5zwh6b4w803y4xmffilsjnnfgi72b5n0-ruby4.1-eventmachine-1.2.7/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/eventmachine-1.2.7/gem_make.out</pre>

rubyPackages_4_1.hpricot
<pre>      |         ^
hpricot_scan.rl:736:33: error: expected expression
  736 |   obj = Data_Make_Struct(klass, struct hpricot_struct, hstruct_mark, hstruct_free, st);
      |                                 ^
hpricot_scan.rl:803:13: warning: implicit conversion loses integer precision: &#x27;rb_len_t&#x27; (aka &#x27;long&#x27;) to &#x27;int&#x27; [-Wshorten-64-to-32]
  803 |   int len = RARRAY_LEN(members);
      |       ~~~   ^~~~~~~~~~~~~~~~~~~
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/core/rarray.h:50:36: note: expanded from macro &#x27;RARRAY_LEN&#x27;
   50 | #define RARRAY_LEN                 rb_array_len                 /**&lt; @alias{rb_array_len} */
      |                                    ^
hpricot_scan.rl:809:15: warning: implicit conversion loses integer precision: &#x27;unsigned long&#x27; to &#x27;int&#x27; [-Wshorten-64-to-32]
  809 |     int len = strlen(name);
      |         ~~~   ^~~~~~~~~~~~
33 warnings and 10 errors generated.
make: *** [Makefile:251: hpricot_scan.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/kj6w736fxj4cj4xf8nk8bzm5q8qgxfm6-ruby4.1-hpricot-0.8.6/lib/ruby/gems/4.1.0/gems/hpricot-0.8.6 for inspection.
Results logged to /nix/store/kj6w736fxj4cj4xf8nk8bzm5q8qgxfm6-ruby4.1-hpricot-0.8.6/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/hpricot-0.8.6/gem_make.out</pre>

rubyPackages_4_1.iconv
<pre>      |         ~~~~~~~~~~  ^
iconv.c:486:5: error: call to undeclared function &#x27;OBJ_INFECT&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  486 |     OBJ_INFECT(ret, str);
      |     ^
iconv.c:579:4: error: call to undeclared function &#x27;OBJ_INFECT&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  579 |                         OBJ_INFECT(ret, str);
      |                         ^
iconv.c:641:12: error: call to undeclared function &#x27;Data_Wrap_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  641 |     return Data_Wrap_Struct(klass, 0, ICONV_FREE, 0);
      |            ^
iconv.c:773:12: error: call to undeclared function &#x27;Data_Wrap_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  773 |     self = Data_Wrap_Struct(self, NULL, ICONV_FREE, (void *)cd);
      |            ^
5 errors generated.
make: *** [Makefile:251: iconv.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/6b4gw460p6nrcdl9sr3mb95i39b66d18-ruby4.1-iconv-1.1.0/lib/ruby/gems/4.1.0/gems/iconv-1.1.0 for inspection.
Results logged to /nix/store/6b4gw460p6nrcdl9sr3mb95i39b66d18-ruby4.1-iconv-1.1.0/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/iconv-1.1.0/gem_make.out</pre>

rubyPackages_4_1.libxml-ruby
<pre>ruby_xml_attr.c:197:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  197 |   Data_Get_Struct(self, xmlAttr, xattr);
      |   ^
ruby_xml_attr.c:197:25: error: unexpected type name &#x27;xmlAttr&#x27;: expected expression
  197 |   Data_Get_Struct(self, xmlAttr, xattr);
      |                         ^
ruby_xml_attr.c:210:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  210 |   Data_Get_Struct(self, xmlAttr, xattr);
      |   ^
ruby_xml_attr.c:210:25: error: unexpected type name &#x27;xmlAttr&#x27;: expected expression
  210 |   Data_Get_Struct(self, xmlAttr, xattr);
      |                         ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:251: ruby_xml_attr.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/mql0m4jgvnn7fccvdbshjih2dda5mi17-ruby4.1-libxml-ruby-5.0.5/lib/ruby/gems/4.1.0/gems/libxml-ruby-5.0.5 for inspection.
Results logged to /nix/store/mql0m4jgvnn7fccvdbshjih2dda5mi17-ruby4.1-libxml-ruby-5.0.5/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/libxml-ruby-5.0.5/gem_make.out</pre>

rubyPackages_4_1.gpgme
<pre>   95 |   Data_Get_Struct(vdh, struct gpgme_data, dh);
      |   ^
gpgme_n.c:470:3: error: expected expression
gpgme_n.c:95:24: note: expanded from macro &#x27;UNWRAP_GPGME_DATA&#x27;
   95 |   Data_Get_Struct(vdh, struct gpgme_data, dh);
      |                        ^
gpgme_n.c:480:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  480 |   UNWRAP_GPGME_DATA(vdh, dh);
      |   ^
gpgme_n.c:95:3: note: expanded from macro &#x27;UNWRAP_GPGME_DATA&#x27;
   95 |   Data_Get_Struct(vdh, struct gpgme_data, dh);
      |   ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:251: gpgme_n.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/qm2ij9b9miq7pqsngc1db665flm7ns0r-ruby4.1-gpgme-2.0.25/lib/ruby/gems/4.1.0/gems/gpgme-2.0.25 for inspection.
Results logged to /nix/store/qm2ij9b9miq7pqsngc1db665flm7ns0r-ruby4.1-gpgme-2.0.25/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/gpgme-2.0.25/gem_make.out</pre>

rubyPackages_4_1.ncursesw
<pre>      |     ^                       ~~~~~~~~
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/anyargs.h:291:150: note: expanded from macro &#x27;rb_define_method&#x27;
  291 | #define rb_define_method(klass, mid, func, arity)           RBIMPL_ANYARGS_DISPATCH_rb_define_method_id((arity), (func))((klass), rb_intern_const(mid), (func), (arity))
      |                                                                                                                                                   ~~~^
form_wrap.c:1440:3: warning: null passed to a callee that requires a non-null argument [-Wnonnull]
 1440 |   RB_CLASS_METH(cFIELD, NULL, new_page,0);
      |   ^                     ~~~~
./form_wrap.h:63:5: note: expanded from macro &#x27;RB_CLASS_METH&#x27;
   63 |     rb_define_method(class, alt_name, (&amp;rbncurs_c_ ## name), nargs); \
      |     ^                       ~~~~~~~~
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/anyargs.h:291:150: note: expanded from macro &#x27;rb_define_method&#x27;
  291 | #define rb_define_method(klass, mid, func, arity)           RBIMPL_ANYARGS_DISPATCH_rb_define_method_id((arity), (func))((klass), rb_intern_const(mid), (func), (arity))
      |                                                                                                                                                   ~~~^
8 warnings and 9 errors generated.
make: *** [Makefile:261: form_wrap.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/amps3igy7nmvjmb3x460mz16b5gnry23-ruby4.1-ncursesw-1.4.13/lib/ruby/gems/4.1.0/gems/ncursesw-1.4.13 for inspection.
Results logged to /nix/store/amps3igy7nmvjmb3x460mz16b5gnry23-ruby4.1-ncursesw-1.4.13/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/ncursesw-1.4.13/gem_make.out</pre>

rubyPackages_4_1.patron
<pre>session_ext.c:856:5: warning: &#x27;curl_formfree&#x27; is deprecated: since 7.56.0. Use curl_mime_free() [-Wdeprecated-declarations]
  856 |     curl_formfree(state-&gt;post);
      |     ^
/nix/store/nn0v9s6vway00rhw5yladp701y37xaf7-curl-8.22.0-dev/include/curl/curl.h:2697:18: note: &#x27;curl_formfree&#x27; has been explicitly marked deprecated here
 2697 | CURL_EXTERN void CURL_DEPRECATED(7.56.0, &quot;Use curl_mime_free()&quot;)
      |                  ^
/nix/store/nn0v9s6vway00rhw5yladp701y37xaf7-curl-8.22.0-dev/include/curl/curl.h:44:18: note: expanded from macro &#x27;CURL_DEPRECATED&#x27;
   44 |   __attribute__((deprecated(&quot;since &quot; # version &quot;. &quot; message)))
      |                  ^
session_ext.c:948:22: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
  948 | void Init_session_ext() {
      |                      ^
      |                       void
184 warnings and 4 errors generated.
make: *** [Makefile:251: session_ext.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/dywxrz7zr1pp75b2gavxcx94bp4fif9f-ruby4.1-patron-0.13.4/lib/ruby/gems/4.1.0/gems/patron-0.13.4 for inspection.
Results logged to /nix/store/dywxrz7zr1pp75b2gavxcx94bp4fif9f-ruby4.1-patron-0.13.4/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/patron-0.13.4/gem_make.out</pre>

rubyPackages_4_1.pcaprub
<pre>pcaprub.c:376:25: error: unexpected type name &#x27;rbpcap_t&#x27;: expected expression
  376 |   Data_Get_Struct(self, rbpcap_t, rbp);
      |                         ^
pcaprub.c:416:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  416 |   Data_Get_Struct(self, rbpcap_t, rbp);
      |   ^
pcaprub.c:416:25: error: unexpected type name &#x27;rbpcap_t&#x27;: expected expression
  416 |   Data_Get_Struct(self, rbpcap_t, rbp);
      |                         ^
pcaprub.c:461:3: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  461 |   Data_Get_Struct(self, rbpcap_t, rbp);
      |   ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:251: pcaprub.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/xpn2gz3x6jpip3mhcpk5k0bdn0mhg114-ruby4.1-pcaprub-0.13.3/lib/ruby/gems/4.1.0/gems/pcaprub-0.13.3 for inspection.
Results logged to /nix/store/xpn2gz3x6jpip3mhcpk5k0bdn0mhg114-ruby4.1-pcaprub-0.13.3/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/pcaprub-0.13.3/gem_make.out</pre>

rubyPackages_4_1.ruby-terminfo
<pre>      |                                                     ^
terminfo.c:307:15: warning: &#x27;fd&#x27; is deprecated: rb_io_descriptor [-Wdeprecated-declarations]
  307 |   ret = ioctl(FILENO(fptr), TIOCSWINSZ, &amp;sz);
      |               ^
terminfo.c:254:30: note: expanded from macro &#x27;FILENO&#x27;
  254 | # define FILENO(fptr) (fptr-&gt;fd)
      |                              ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/io.h:305:5: note: &#x27;fd&#x27; has been explicitly marked deprecated here
  305 |     RBIMPL_ATTR_DEPRECATED((&quot;rb_io_descriptor&quot;))
      |     ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/attr/deprecated.h:36:53: note: expanded from macro &#x27;RBIMPL_ATTR_DEPRECATED&#x27;
   36 | # define RBIMPL_ATTR_DEPRECATED(msg) __attribute__((__deprecated__ msg))
      |                                                     ^
2 warnings and 2 errors generated.
make: *** [Makefile:258: terminfo.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/nd9imwwjx5iafrlr5li7djczgqpffipa-ruby4.1-ruby-terminfo-0.1.1/lib/ruby/gems/4.1.0/gems/ruby-terminfo-0.1.1 for inspection.
Results logged to /nix/store/nd9imwwjx5iafrlr5li7djczgqpffipa-ruby4.1-ruby-terminfo-0.1.1/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/ruby-terminfo-0.1.1/gem_make.out</pre>

rubyPackages_4_1.rugged
<pre>
current directory: /nix/store/qzni48pbrhqqvvml5vp9pc6kah8dwsns-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0/ext/rugged
make DESTDIR\= sitearchdir\=./.gem.20261023-72344-t1yj92 sitelibdir\=./.gem.20261023-72344-t1yj92 clean

current directory: /nix/store/qzni48pbrhqqvvml5vp9pc6kah8dwsns-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0/ext/rugged
make DESTDIR\= sitearchdir\=./.gem.20261023-72344-t1yj92 sitelibdir\=./.gem.20261023-72344-t1yj92
compiling rugged.c
rugged.c:340:1: warning: function &#x27;rugged_exception_raise&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
  340 | {
      | ^
rugged.c:681:21: error: call to undeclared function &#x27;Data_Wrap_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  681 |         rb_mShutdownHook = Data_Wrap_Struct(rb_cObject, NULL, &amp;cleanup_cb, NULL);
      |                            ^
1 warning and 1 error generated.
make: *** [Makefile:251: rugged.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/qzni48pbrhqqvvml5vp9pc6kah8dwsns-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0 for inspection.
Results logged to /nix/store/qzni48pbrhqqvvml5vp9pc6kah8dwsns-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/rugged-1.9.0/gem_make.out</pre>

rubyPackages_4_1.taglib-ruby
<pre>      |   ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/cxxanyargs.hpp:641:141: note: expanded from macro &#x27;rb_define_method&#x27;
  641 | #define rb_define_method(klass, mid, func, arity)           ::ruby::backward::cxxanyargs::define_method::rb_define_method::specific&lt;arity&gt;::define(klass, mid, func)
      |                                                                                                                                             ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/cxxanyargs.hpp:513:9: note: &#x27;define&#x27; has been explicitly marked deprecated here
  513 |         RUBY_CXX_DEPRECATED(&quot;use of ANYARGS is deprecated&quot;)
      |         ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/backward/2/attributes.h:79:35: note: expanded from macro &#x27;RUBY_CXX_DEPRECATED&#x27;
   79 | #define RUBY_CXX_DEPRECATED(mseg) RBIMPL_ATTR_DEPRECATED((mseg))
      |                                   ^
/nix/store/ppfg0dpzk0wac238z6iqjqfyjd4k7prg-ruby-4.1.0-preview1/include/ruby-4.1.0+5/ruby/internal/attr/deprecated.h:36:53: note: expanded from macro &#x27;RBIMPL_ATTR_DEPRECATED&#x27;
   36 | # define RBIMPL_ATTR_DEPRECATED(msg) __attribute__((__deprecated__ msg))
      |                                                     ^
60 warnings and 12 errors generated.
make: *** [Makefile:235: taglib_base_wrap.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/qvpq1gcmrmika7cnb7rpqdh9c1s50vph-ruby4.1-taglib-ruby-2.0.0/lib/ruby/gems/4.1.0/gems/taglib-ruby-2.0.0 for inspection.
Results logged to /nix/store/qvpq1gcmrmika7cnb7rpqdh9c1s50vph-ruby4.1-taglib-ruby-2.0.0/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/taglib-ruby-2.0.0/gem_make.out</pre>

rubyPackages_4_1.uuid4r
<pre>      | ^
uuid4r.c:334:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  334 | uuid4r_uuid_v1(argc, argv, self)
      | ^
uuid4r.c:355:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  355 | uuid4r_uuid_v4(argc, argv, self)
      | ^
uuid4r.c:376:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  376 | uuid4r_uuid_v3(argc, argv, self)
      | ^
uuid4r.c:400:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  400 | uuid4r_uuid_v5(argc, argv, self)
      | ^
17 warnings and 15 errors generated.
make: *** [Makefile:251: uuid4r.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/7a9zifbmw9dpxvamk4ki7p2sg74wxxsd-ruby4.1-uuid4r-0.2.0/lib/ruby/gems/4.1.0/gems/uuid4r-0.2.0 for inspection.
Results logged to /nix/store/7a9zifbmw9dpxvamk4ki7p2sg74wxxsd-ruby4.1-uuid4r-0.2.0/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/uuid4r-0.2.0/gem_make.out</pre>

rubyPackages_4_1.zookeeper
<pre>  183 |   FETCH_DATA_PTR(SELF, ZK); \
      |   ^
zkrb.c:177:3: note: expanded from macro &#x27;FETCH_DATA_PTR&#x27;
  177 |   Data_Get_Struct(rb_iv_get(SELF, &quot;@_data&quot;), zkrb_instance_data_t, ZK); \
      |   ^
zkrb.c:597:3: error: unexpected type name &#x27;zkrb_instance_data_t&#x27;: expected expression
zkrb.c:183:3: note: expanded from macro &#x27;STANDARD_PREAMBLE&#x27;
  183 |   FETCH_DATA_PTR(SELF, ZK); \
      |   ^
zkrb.c:177:46: note: expanded from macro &#x27;FETCH_DATA_PTR&#x27;
  177 |   Data_Get_Struct(rb_iv_get(SELF, &quot;@_data&quot;), zkrb_instance_data_t, ZK); \
      |                                              ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:251: zkrb.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/l33qkkb27mrfmh8vsc6f7zfzrhdfssyx-ruby4.1-zookeeper-1.5.5/lib/ruby/gems/4.1.0/gems/zookeeper-1.5.5 for inspection.
Results logged to /nix/store/l33qkkb27mrfmh8vsc6f7zfzrhdfssyx-ruby4.1-zookeeper-1.5.5/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/zookeeper-1.5.5/gem_make.out</pre>

rubyPackages_4_1.ruby-libvirt
<pre>      |             ^
_libvirt.c:450:45: error: expected expression
  450 |             Data_Get_Struct(libvirt_opaque, void *, op);
      |                                             ^
_libvirt.c:467:18: error: call to undeclared function &#x27;Data_Wrap_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  467 |                  Data_Wrap_Struct(rb_class_of(add_timeout), NULL, NULL, cb));
      |                  ^
_libvirt.c:546:13: error: call to undeclared function &#x27;Data_Get_Struct&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  546 |             Data_Get_Struct(libvirt_opaque, void *, op);
      |             ^
_libvirt.c:546:45: error: expected expression
  546 |             Data_Get_Struct(libvirt_opaque, void *, op);
      |                                             ^
2 warnings and 10 errors generated.
make: *** [Makefile:251: _libvirt.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/09hpkmmmmr5cdglc2667vvxhskbn64s5-ruby4.1-ruby-libvirt-0.8.4/lib/ruby/gems/4.1.0/gems/ruby-libvirt-0.8.4 for inspection.
Results logged to /nix/store/09hpkmmmmr5cdglc2667vvxhskbn64s5-ruby4.1-ruby-libvirt-0.8.4/lib/ruby/gems/4.1.0/extensions/arm64-darwin-25/4.1.0+5/ruby-libvirt-0.8.4/gem_make.out</pre>
