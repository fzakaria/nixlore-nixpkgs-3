From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_1: init at 4.1.0
Date: Wed, 09 Dec 2026 21:10:13 +0000
Message-ID: <576805.c7565928941@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805#issuecomment-7565928941
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209211013.UJ0zOdNSGeLkrymW3YQv5IGre5-gG5YizdYlkYdgjkI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576805`
Commit: `a3da4737657e8365d3c07a99dcedc97cf312cdff`

---
### `x86_64-linux`

  ❌ 62 packages failed to build:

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
- rubyPackages_4_1.iconv
- rubyPackages_4_1.jekyll
- rubyPackages_4_1.jekyll-archives
- rubyPackages_4_1.jekyll-avatar
- rubyPackages_4_1.gpgme
- rubyPackages_4_1.jekyll-default-layout
- rubyPackages_4_1.jekyll-feed
- rubyPackages_4_1.jekyll-favicon
- rubyPackages_4_1.jekyll-commonmark
- rubyPackages_4_1.jekyll-commonmark-ghpages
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
- rubyPackages_4_1.jekyll-theme-hacker
- rubyPackages_4_1.jekyll-theme-leap-day
- rubyPackages_4_1.jekyll-theme-merlot
- rubyPackages_4_1.jekyll-theme-midnight
- rubyPackages_4_1.jekyll-theme-minimal
- rubyPackages_4_1.jekyll-theme-modernist
- rubyPackages_4_1.jekyll-include-cache
- rubyPackages_4_1.jekyll-theme-slate
- rubyPackages_4_1.jekyll-theme-tactile
- rubyPackages_4_1.jekyll-theme-time-machine
- rubyPackages_4_1.jekyll-github-metadata
- rubyPackages_4_1.jekyll-theme-primer
- rubyPackages_4_1.jekyll-titles-from-headings
- rubyPackages_4_1.libxml-ruby
- rubyPackages_4_1.jekyll-webmention_io
- rubyPackages_4_1.ncursesw
- rubyPackages_4_1.minima
- rubyPackages_4_1.patron
- rubyPackages_4_1.pcaprub
- rubyPackages_4_1.jemoji
- rubyPackages_4_1.github-pages
- rubyPackages_4_1.pry-byebug
- rubyPackages_4_1.ruby-terminfo
- rubyPackages_4_1.ruby-lxc
- rubyPackages_4_1.rugged
- rubyPackages_4_1.taglib-ruby
- rubyPackages_4_1.uuid4r
- rubyPackages_4_1.zookeeper
- rubyPackages_4_1.ruby-libvirt

  ✅ 361 packages built:

- rubyPackages_4_1.actionpack
- rubyPackages_4_1.actionview
- rubyPackages_4_1.actioncable
- rubyPackages_4_1.CFPropertyList
- rubyPackages_4_1.activejob
- rubyPackages_4_1.actionmailer
- rubyPackages_4_1.activesupport
- rubyPackages_4_1.addressable
- rubyPackages_4_1.algoliasearch
- rubyPackages_4_1.ansi
- rubyPackages_4_1.ast
- rubyPackages_4_1.activemodel
- rubyPackages_4_1.activerecord
- rubyPackages_4_1.activestorage
- rubyPackages_4_1.actiontext
- rubyPackages_4_1.actionmailbox
- rubyPackages_4_1.base64
- rubyPackages_4_1.benchmark
- rubyPackages_4_1.bigdecimal
- rubyPackages_4_1.bindata
- rubyPackages_4_1.builder
- rubyPackages_4_1.bacon
- rubyPackages_4_1.atomos
- rubyPackages_4_1.camping
- rubyPackages_4_1.certified
- rubyPackages_4_1.backport
- rubyPackages_4_1.cf-uaa-lib
- rubyPackages_4_1.cgi
- rubyPackages_4_1.charlock_holmes
- rubyPackages_4_1.childprocess
- rubyPackages_4_1.claide
- rubyPackages_4_1.clamp
- rubyPackages_4_1.cairo
- rubyPackages_4_1.cairo-gobject
- rubyPackages_4_1.cld3
- rubyPackages_4_1.cocoapods-art
- rubyPackages_4_1.atk
- rubyPackages_4_1.cocoapods-clean
- rubyPackages_4_1.awesome_print
- rubyPackages_4_1.cocoapods-core
- rubyPackages_4_1.cocoapods-coverage
- rubyPackages_4_1.cocoapods-deintegrate
- rubyPackages_4_1.cocoapods-dependencies
- rubyPackages_4_1.cocoapods
- rubyPackages_4_1.cocoapods-downloader
- rubyPackages_4_1.cocoapods-disable-podfile-validations
- rubyPackages_4_1.cocoapods-fix-react-native
- rubyPackages_4_1.cocoapods-generate
- rubyPackages_4_1.cocoapods-git_url_rewriter
- rubyPackages_4_1.cocoapods-keys
- rubyPackages_4_1.cocoapods-open
- rubyPackages_4_1.cocoapods-plugins
- rubyPackages_4_1.cocoapods-search
- rubyPackages_4_1.cocoapods-testing
- rubyPackages_4_1.cocoapods-trunk
- rubyPackages_4_1.cocoapods-try
- rubyPackages_4_1.cocoapods-try-release-fix
- rubyPackages_4_1.cocoapods-update-if-you-dare
- rubyPackages_4_1.cocoapods-whitelist
- rubyPackages_4_1.cocoapods-wholemodule
- rubyPackages_4_1.coderay
- rubyPackages_4_1.cocoapods-expert-difficulty
- rubyPackages_4_1.cocoapods-clean_build_phases_scripts
- rubyPackages_4_1.colorator
- rubyPackages_4_1.colored2
- rubyPackages_4_1.coffee-script-source
- rubyPackages_4_1.concurrent-ruby
- rubyPackages_4_1.connection_pool
- rubyPackages_4_1.cookiejar
- rubyPackages_4_1.crass
- rubyPackages_4_1.csv
- rubyPackages_4_1.coffee-script
- rubyPackages_4_1.daemons
- rubyPackages_4_1.data_objects
- rubyPackages_4_1.date
- rubyPackages_4_1.cocoapods-browser
- rubyPackages_4_1.cocoapods-deploy
- rubyPackages_4_1.dep-selector-libgecode
- rubyPackages_4_1.diff-lcs
- rubyPackages_4_1.differ
- rubyPackages_4_1.dip
- rubyPackages_4_1.dnsruby
- rubyPackages_4_1.docile
- rubyPackages_4_1.domain_name
- rubyPackages_4_1.dotenv
- rubyPackages_4_1.drb
- rubyPackages_4_1.cocoapods-acknowledgements
- rubyPackages_4_1.curses
- rubyPackages_4_1.erb
- rubyPackages_4_1.erubi
- rubyPackages_4_1.escape
- rubyPackages_4_1.ethon
- rubyPackages_4_1.excon
- rubyPackages_4_1.elftools
- rubyPackages_4_1.execjs
- rubyPackages_4_1.debug
- rubyPackages_4_1.ffi
- rubyPackages_4_1.ffi-compiler
- rubyPackages_4_1.ffi-rzmq-core
- rubyPackages_4_1.fiddle
- rubyPackages_4_1.fog-core
- rubyPackages_4_1.fog-dnsimple
- rubyPackages_4_1.fog-json
- rubyPackages_4_1.formatador
- rubyPackages_4_1.forwardable
- rubyPackages_4_1.forwardable-extended
- rubyPackages_4_1.fourflusher
- rubyPackages_4_1.fuzzy_match
- rubyPackages_4_1.crabstone
- rubyPackages_4_1.faraday-net_http
- rubyPackages_4_1.gemoji
- rubyPackages_4_1.gettext
- rubyPackages_4_1.gh_inspector
- rubyPackages_4_1.dentaku
- rubyPackages_4_1.git
- rubyPackages_4_1.erb-formatter
- rubyPackages_4_1.faraday
- rubyPackages_4_1.gitlab-markup
- rubyPackages_4_1.gio2
- rubyPackages_4_1.globalid
- rubyPackages_4_1.gobject-introspection
- rubyPackages_4_1.github-pages-health-check
- rubyPackages_4_1.gdk_pixbuf2
- rubyPackages_4_1.glib2
- rubyPackages_4_1.gdk3
- rubyPackages_4_1.highline
- rubyPackages_4_1.hike
- rubyPackages_4_1.hitimes
- rubyPackages_4_1.html-pipeline
- rubyPackages_4_1.htmlbeautifier
- rubyPackages_4_1.http
- rubyPackages_4_1.http-accept
- rubyPackages_4_1.http-cookie
- rubyPackages_4_1.http-form_data
- rubyPackages_4_1.httpclient
- rubyPackages_4_1.i18n
- rubyPackages_4_1.idn-ruby
- rubyPackages_4_1.indieweb-endpoints
- rubyPackages_4_1.io-console
- rubyPackages_4_1.irb
- rubyPackages_4_1.jaro_winkler
- rubyPackages_4_1.jbuilder
- rubyPackages_4_1.jekyll-coffeescript
- rubyPackages_4_1.hashie
- rubyPackages_4_1.haml
- rubyPackages_4_1.jekyll-paginate
- rubyPackages_4_1.jekyll-sass-converter
- rubyPackages_4_1.jekyll-swiss
- rubyPackages_4_1.gtk3
- rubyPackages_4_1.jekyll-watch
- rubyPackages_4_1.json
- rubyPackages_4_1.json-schema
- rubyPackages_4_1.json_pure
- rubyPackages_4_1.jsonpath
- rubyPackages_4_1.jwt
- rubyPackages_4_1.keystone-engine
- rubyPackages_4_1.kramdown
- rubyPackages_4_1.kramdown-parser-gfm
- rubyPackages_4_1.kramdown-rfc2629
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
- rubyPackages_4_1.mercenary
- rubyPackages_4_1.method_source
- rubyPackages_4_1.mime-types
- rubyPackages_4_1.mime-types-data
- rubyPackages_4_1.jekyll-gist
- rubyPackages_4_1.mini_mime
- rubyPackages_4_1.mini_portile2
- rubyPackages_4_1.jmespath
- rubyPackages_4_1.minitest
- rubyPackages_4_1.molinillo
- rubyPackages_4_1.msgpack
- rubyPackages_4_1.multi_json
- rubyPackages_4_1.mustermann
- rubyPackages_4_1.mutex_m
- rubyPackages_4_1.mini_magick
- rubyPackages_4_1.nanaimo
- rubyPackages_4_1.nap
- rubyPackages_4_1.native-package-installer
- rubyPackages_4_1.mysql2
- rubyPackages_4_1.net-http
- rubyPackages_4_1.net-http-persistent
- rubyPackages_4_1.net-imap
- rubyPackages_4_1.net-pop
- rubyPackages_4_1.net-protocol
- rubyPackages_4_1.net-smtp
- rubyPackages_4_1.netrc
- rubyPackages_4_1.nio4r
- rubyPackages_4_1.nokogiri
- rubyPackages_4_1.observer
- rubyPackages_4_1.octokit
- rubyPackages_4_1.og-corefoundation
- rubyPackages_4_1.one_gadget
- rubyPackages_4_1.openssl
- rubyPackages_4_1.optimist
- rubyPackages_4_1.os
- rubyPackages_4_1.ostruct
- rubyPackages_4_1.ovirt-engine-sdk
- rubyPackages_4_1.pandocomatic
- rubyPackages_4_1.pango
- rubyPackages_4_1.net-ssh
- rubyPackages_4_1.net-scp
- rubyPackages_4_1.paru
- rubyPackages_4_1.parser
- rubyPackages_4_1.pathutil
- rubyPackages_4_1.pg
- rubyPackages_4_1.pkg-config
- rubyPackages_4_1.pastel
- rubyPackages_4_1.pp
- rubyPackages_4_1.prettier
- rubyPackages_4_1.prettier_print
- rubyPackages_4_1.prettyprint
- rubyPackages_4_1.prime
- rubyPackages_4_1.polyglot
- rubyPackages_4_1.process_executer
- rubyPackages_4_1.parallel
- rubyPackages_4_1.pry
- rubyPackages_4_1.psych
- rubyPackages_4_1.public_suffix
- rubyPackages_4_1.opus-ruby
- rubyPackages_4_1.racc
- rubyPackages_4_1.rack
- rubyPackages_4_1.rack-protection
- rubyPackages_4_1.rack-session
- rubyPackages_4_1.rack-test
- rubyPackages_4_1.prism
- rubyPackages_4_1.rails-dom-testing
- rubyPackages_4_1.rails-html-sanitizer
- rubyPackages_4_1.puma
- rubyPackages_4_1.rainbow
- rubyPackages_4_1.rake
- rubyPackages_4_1.rb-fsevent
- rubyPackages_4_1.rb-inotify
- rubyPackages_4_1.rb-readline
- rubyPackages_4_1.rbnacl
- rubyPackages_4_1.rbs
- rubyPackages_4_1.rchardet
- rubyPackages_4_1.rdoc
- rubyPackages_4_1.re2
- rubyPackages_4_1.red-colors
- rubyPackages_4_1.redcarpet
- rubyPackages_4_1.redis
- rubyPackages_4_1.redis-client
- rubyPackages_4_1.redis-rack
- rubyPackages_4_1.redis-store
- rubyPackages_4_1.regexp_parser
- rubyPackages_4_1.reline
- rubyPackages_4_1.rest-client
- rubyPackages_4_1.reverse_markdown
- rubyPackages_4_1.rexml
- rubyPackages_4_1.rmagick
- rubyPackages_4_1.rmate
- rubyPackages_4_1.rouge
- rubyPackages_4_1.rpam2
- rubyPackages_4_1.pry-doc
- rubyPackages_4_1.rspec-core
- rubyPackages_4_1.rspec-expectations
- rubyPackages_4_1.rspec-mocks
- rubyPackages_4_1.rspec-support
- rubyPackages_4_1.pwntools
- rubyPackages_4_1.rubocop-ast
- rubyPackages_4_1.rackup
- rubyPackages_4_1.ruby-graphviz
- rubyPackages_4_1.ruby-keychain
- rubyPackages_4_1.railties
- rubyPackages_4_1.ruby-lsp
- rubyPackages_4_1.rails
- rubyPackages_4_1.ruby-macho
- rubyPackages_4_1.ruby-progressbar
- rubyPackages_4_1.rspec
- rubyPackages_4_1.ruby2_keywords
- rubyPackages_4_1.ruby2ruby
- rubyPackages_4_1.ruby_parser
- rubyPackages_4_1.rubyserial
- rubyPackages_4_1.rubyzip
- rubyPackages_4_1.safe_yaml
- rubyPackages_4_1.sass
- rubyPackages_4_1.sass-listen
- rubyPackages_4_1.rubocop
- rubyPackages_4_1.sawyer
- rubyPackages_4_1.rubocop-performance
- rubyPackages_4_1.seccomp-tools
- rubyPackages_4_1.securerandom
- rubyPackages_4_1.sequel
- rubyPackages_4_1.sequel_pg
- rubyPackages_4_1.sexp_processor
- rubyPackages_4_1.simplecov
- rubyPackages_4_1.simplecov-html
- rubyPackages_4_1.simplecov_json_formatter
- rubyPackages_4_1.simpleidn
- rubyPackages_4_1.sinatra
- rubyPackages_4_1.singleton
- rubyPackages_4_1.slather
- rubyPackages_4_1.sassc
- rubyPackages_4_1.snappy
- rubyPackages_4_1.scrypt
- rubyPackages_4_1.snmp
- rubyPackages_4_1.solargraph
- rubyPackages_4_1.standard
- rubyPackages_4_1.standard-custom
- rubyPackages_4_1.standard-performance
- rubyPackages_4_1.stringio
- rubyPackages_4_1.syntax_tree
- rubyPackages_4_1.syntax_tree-haml
- rubyPackages_4_1.syntax_tree-rbs
- rubyPackages_4_1.temple
- rubyPackages_4_1.terminal-table
- rubyPackages_4_1.text
- rubyPackages_4_1.thor
- rubyPackages_4_1.thrift
- rubyPackages_4_1.tilt
- rubyPackages_4_1.timeout
- rubyPackages_4_1.tiny_tds
- rubyPackages_4_1.track_open_instances
- rubyPackages_4_1.slop
- rubyPackages_4_1.tsort
- rubyPackages_4_1.treetop
- rubyPackages_4_1.tty-color
- rubyPackages_4_1.tty-command
- rubyPackages_4_1.typhoeus
- rubyPackages_4_1.tzinfo
- rubyPackages_4_1.uglifier
- rubyPackages_4_1.unf_ext
- rubyPackages_4_1.unicode-blocks
- rubyPackages_4_1.unicode-display_width
- rubyPackages_4_1.unicode-emoji
- rubyPackages_4_1.unicode-name
- rubyPackages_4_1.unicode-scripts
- rubyPackages_4_1.unicode-types
- rubyPackages_4_1.uri
- rubyPackages_4_1.useragent
- rubyPackages_4_1.webmention
- rubyPackages_4_1.webrick
- rubyPackages_4_1.websocket-driver
- rubyPackages_4_1.websocket-extensions
- rubyPackages_4_1.whois
- rubyPackages_4_1.xcodeproj
- rubyPackages_4_1.xctasks
- rubyPackages_4_1.yard
- rubyPackages_4_1.yard-activesupport-concern
- rubyPackages_4_1.yard-solargraph
- rubyPackages_4_1.zeitwerk
- rubyPackages_4_1.semian
- ruby_4_1
- rubyPackages_4_1.ruby-vips
- rubyPackages_4_1.sqlite3
- rubyPackages_4_1.tty-option

---

Error logs: `x86_64-linux`

rubyPackages_4_1.byebug
<pre>  363 |   Data_Get_Struct(rb_breakpoint, breakpoint_t, breakpoint);
      |                                  ^~~~~~~~~~~~
breakpoint.c: In function &#x27;check_breakpoint_by_pos&#x27;:
breakpoint.c:400:34: error: expected expression before &#x27;breakpoint_t&#x27;
  400 |   Data_Get_Struct(rb_breakpoint, breakpoint_t, breakpoint);
      |                                  ^~~~~~~~~~~~
breakpoint.c: In function &#x27;check_breakpoint_by_method&#x27;:
breakpoint.c:417:34: error: expected expression before &#x27;breakpoint_t&#x27;
  417 |   Data_Get_Struct(rb_breakpoint, breakpoint_t, breakpoint);
      |                                  ^~~~~~~~~~~~
breakpoint.c: In function &#x27;check_breakpoint_by_expr&#x27;:
breakpoint.c:440:34: error: expected expression before &#x27;breakpoint_t&#x27;
  440 |   Data_Get_Struct(rb_breakpoint, breakpoint_t, breakpoint);
      |                                  ^~~~~~~~~~~~
make: *** [Makefile:251: breakpoint.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/pvzq8awrb97zd7wbix8kd63g8wqzrbqz-ruby4.1-byebug-12.0.0/lib/ruby/gems/4.1.0/gems/byebug-12.0.0 for inspection.
Results logged to /nix/store/pvzq8awrb97zd7wbix8kd63g8wqzrbqz-ruby4.1-byebug-12.0.0/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/byebug-12.0.0/gem_make.out</pre>

rubyPackages_4_1.commonmarker
<pre> 1127 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^~~~~~~~~~
commonmarker.c: In function &#x27;rb_node_get_table_alignments&#x27;:
commonmarker.c:1143:25: error: expected expression before &#x27;cmark_node&#x27;
 1143 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^~~~~~~~~~
commonmarker.c: In function &#x27;rb_html_escape_href&#x27;:
commonmarker.c:1172:25: error: expected expression before &#x27;cmark_node&#x27;
 1172 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^~~~~~~~~~
commonmarker.c: In function &#x27;rb_html_escape_html&#x27;:
commonmarker.c:1193:25: error: expected expression before &#x27;cmark_node&#x27;
 1193 |   Data_Get_Struct(self, cmark_node, node);
      |                         ^~~~~~~~~~
make: *** [Makefile:251: commonmarker.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/2b9vl9vmhxlxxk0wdib0c7zr2qb6hiz9-ruby4.1-commonmarker-0.23.12/lib/ruby/gems/4.1.0/gems/commonmarker-0.23.12 for inspection.
Results logged to /nix/store/2b9vl9vmhxlxxk0wdib0c7zr2qb6hiz9-ruby4.1-commonmarker-0.23.12/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/commonmarker-0.23.12/gem_make.out</pre>

rubyPackages_4_1.curb
<pre> 1804 |   CURLOPTDEPRECATED(CURLOPT_REDIR_PROTOCOLS, CURLOPTTYPE_LONG, 182,
      |   ^~~~~~~~~~~~~~~~~
curb_easy.c: In function &#x27;ruby_curl_easy_inspect&#x27;:
curb_easy.c:4147:25: error: expected expression before &#x27;ruby_curl_easy&#x27;
 4147 |   Data_Get_Struct(self, ruby_curl_easy, rbce);
      |                         ^~~~~~~~~~~~~~
curb_easy.c: In function &#x27;ruby_curl_easy_escape&#x27;:
curb_easy.c:4179:25: error: expected expression before &#x27;ruby_curl_easy&#x27;
 4179 |   Data_Get_Struct(self, ruby_curl_easy, rbce);
      |                         ^~~~~~~~~~~~~~
curb_easy.c: In function &#x27;ruby_curl_easy_unescape&#x27;:
curb_easy.c:4210:25: error: expected expression before &#x27;ruby_curl_easy&#x27;
 4210 |   Data_Get_Struct(self, ruby_curl_easy, rbce);
      |                         ^~~~~~~~~~~~~~
make: *** [Makefile:251: curb_easy.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/rvd1lr021caj73x8gcdki5sq21mjqc1b-ruby4.1-curb-1.2.2/lib/ruby/gems/4.1.0/gems/curb-1.2.2 for inspection.
Results logged to /nix/store/rvd1lr021caj73x8gcdki5sq21mjqc1b-ruby4.1-curb-1.2.2/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/curb-1.2.2/gem_make.out</pre>

rubyPackages_4_1.digest-sha3
<pre>   75 |                 Data_Get_Struct(self, hashState, ctx);
      |                                       ^~~~~~~~~
sha3.c: In function &#x27;rb_sha3_finish&#x27;:
sha3.c:87:31: error: expected expression before &#x27;hashState&#x27;
   87 |         Data_Get_Struct(self, hashState, ctx);
      |                               ^~~~~~~~~
sha3.c: In function &#x27;rb_sha3_digest_length&#x27;:
sha3.c:100:31: error: expected expression before &#x27;hashState&#x27;
  100 |         Data_Get_Struct(self, hashState, ctx);
      |                               ^~~~~~~~~
sha3.c: In function &#x27;rb_sha3_block_length&#x27;:
sha3.c:108:31: error: expected expression before &#x27;hashState&#x27;
  108 |         Data_Get_Struct(self, hashState, ctx);
      |                               ^~~~~~~~~
make: *** [Makefile:251: sha3.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/dsvvcwybzyjym7wnzpf8ldlfdwyanhaf-ruby4.1-digest-sha3-1.0.2/lib/ruby/gems/4.1.0/gems/digest-sha3-1.0.2 for inspection.
Results logged to /nix/store/dsvvcwybzyjym7wnzpf8ldlfdwyanhaf-ruby4.1-digest-sha3-1.0.2/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/digest-sha3-1.0.2/gem_make.out</pre>

rubyPackages_4_1.do_sqlite3
<pre>  249 |   Data_Get_Struct(sqlite3_connection, sqlite3, db);
      |                                       ^~~~~~~
do_sqlite3.c: In function &#x27;do_sqlite3_cCommand_execute_reader&#x27;:
do_sqlite3.c:281:39: error: expected expression before &#x27;sqlite3&#x27;
  281 |   Data_Get_Struct(sqlite3_connection, sqlite3, db);
      |                                       ^~~~~~~
do_sqlite3.c: In function &#x27;do_sqlite3_cReader_close&#x27;:
do_sqlite3.c:332:33: error: expected expression before &#x27;sqlite3_stmt&#x27;
  332 |     Data_Get_Struct(reader_obj, sqlite3_stmt, reader);
      |                                 ^~~~~~~~~~~~
do_sqlite3.c: In function &#x27;do_sqlite3_cReader_next&#x27;:
do_sqlite3.c:356:27: error: expected expression before &#x27;sqlite3_stmt&#x27;
  356 |   Data_Get_Struct(reader, sqlite3_stmt, sqlite_reader);
      |                           ^~~~~~~~~~~~
make: *** [Makefile:251: do_sqlite3.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/2nxhhfwcqfagyb5g6iyjngkp4mzb4l68-ruby4.1-do_sqlite3-0.10.17/lib/ruby/gems/4.1.0/gems/do_sqlite3-0.10.17 for inspection.
Results logged to /nix/store/2nxhhfwcqfagyb5g6iyjngkp4mzb4l68-ruby4.1-do_sqlite3-0.10.17/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/do_sqlite3-0.10.17/gem_make.out</pre>

rubyPackages_4_1.eventmachine
<pre>  121 |         rb_define_method (Mapper, &quot;close&quot;, (VALUE(*)(...))mapper_close, 0);
      |         ^~~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:517:9: note: declared here
  517 |         define(VALUE klass, T mid, type func)
      |         ^~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:641:147: warning: &#x27;static void ruby::backward::cxxanyargs::define_method::driver&lt;T, F&gt;::engine&lt;N, U&gt;::define(VALUE, T, VALUE (*)(...)) [with int N = 2; U = long unsigned int (*)(long unsigned int, long unsigned int, long unsigned int); T = const char*; void (* F)(VALUE, T, VALUE (*)(...), int) = rb_define_method; VALUE = long unsigned int; ruby::backward::cxxanyargs::type = long unsigned int(...)]&#x27; is deprecated: use of ANYARGS is deprecated [-Wdeprecated-declarations]
  641 | #define rb_define_method(klass, mid, func, arity)           ::ruby::backward::cxxanyargs::define_method::rb_define_method::specific&lt;arity&gt;::define(klass, mid, func)
      |                                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
rubymain.cpp:122:9: note: in expansion of macro &#x27;rb_define_method&#x27;
  122 |         rb_define_method (Mapper, &quot;get_chunk&quot;, (VALUE(*)(...))mapper_get_chunk, 2);
      |         ^~~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:517:9: note: declared here
  517 |         define(VALUE klass, T mid, type func)
      |         ^~~~~~
make: *** [Makefile:243: rubymain.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/ga6rnk097cxbk8bpzx6nll4gm91557yx-ruby4.1-eventmachine-1.2.7/lib/ruby/gems/4.1.0/gems/eventmachine-1.2.7 for inspection.
Results logged to /nix/store/ga6rnk097cxbk8bpzx6nll4gm91557yx-ruby4.1-eventmachine-1.2.7/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/eventmachine-1.2.7/gem_make.out</pre>

rubyPackages_4_1.hpricot
<pre>/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/anyargs.h:258:41: note: in definition of macro &#x27;RBIMPL_ANYARGS_DECL&#x27;
  258 | RBIMPL_ANYARGS_ATTRSET(sym) static void sym ## _00(__VA_ARGS__, VALUE(*)(VALUE), int); \
      |                                         ^~~
hpricot_scan.rl:816:47: warning: passing argument 3 of &#x27;rb_define_method_id_01&#x27; from incompatible pointer type [-Wincompatible-pointer-types]
  816 |     rb_define_method(klass, attr_set, set_func[i], 1);
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/anyargs.h:291:154: note: in definition of macro &#x27;rb_define_method&#x27;
  291 | #define rb_define_method(klass, mid, func, arity)           RBIMPL_ANYARGS_DISPATCH_rb_define_method_id((arity), (func))((klass), rb_intern_const(mid), (func), (arity))
      |                                                                                                                                                          ^~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/anyargs.h:279:21: note: expected &#x27;VALUE (*)(VALUE,  VALUE)&#x27; {aka &#x27;long unsigned int (*)(long unsigned int,  long unsigned int)&#x27;} but argument is of type &#x27;VALUE (*)(void)&#x27; {aka &#x27;long unsigned int (*)(void)&#x27;}
  279 | RBIMPL_ANYARGS_DECL(rb_define_method_id, VALUE, ID)
      |                     ^~~~~~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/anyargs.h:259:41: note: in definition of macro &#x27;RBIMPL_ANYARGS_DECL&#x27;
  259 | RBIMPL_ANYARGS_ATTRSET(sym) static void sym ## _01(__VA_ARGS__, VALUE(*)(VALUE, VALUE), int); \
      |                                         ^~~
make: *** [Makefile:251: hpricot_scan.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/rp9k1k40zfiqi70fnca6a89idg5ybvmy-ruby4.1-hpricot-0.8.6/lib/ruby/gems/4.1.0/gems/hpricot-0.8.6 for inspection.
Results logged to /nix/store/rp9k1k40zfiqi70fnca6a89idg5ybvmy-ruby4.1-hpricot-0.8.6/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/hpricot-0.8.6/gem_make.out</pre>

rubyPackages_4_1.iconv
<pre>      |            ^~~~~~~~~~~~~~~~
      |            TypedData_Wrap_Struct
iconv.c: In function &#x27;iconv_s_open&#x27;:
iconv.c:779:42: warning: passing argument 3 of &#x27;rb_ensure&#x27; from incompatible pointer type [-Wincompatible-pointer-types]
  779 |         return rb_ensure(rb_yield, self, (VALUE(*)())iconv_finish, self);
      |                                          ^~~~~~~~~~~~~~~~~~~~~~~~
      |                                          |
      |                                          VALUE (*)(void) {aka long unsigned int (*)(void)}
In file included from /nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/ruby.h:41,
                 from /nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby.h:38,
                 from iconv.c:16:
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/iterator.h:384:62: note: expected &#x27;VALUE (*)(VALUE)&#x27; {aka &#x27;long unsigned int (*)(long unsigned int)&#x27;} but argument is of type &#x27;VALUE (*)(void)&#x27; {aka &#x27;long unsigned int (*)(void)&#x27;}
  384 | VALUE rb_ensure(VALUE (*b_proc)(VALUE), VALUE data1, VALUE (*e_proc)(VALUE), VALUE data2);
      |                                                      ~~~~~~~~^~~~~~~~~~~~~~
make: *** [Makefile:251: iconv.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/pc432q9hs9s2ahkdzwdabypdl94g69xf-ruby4.1-iconv-1.1.0/lib/ruby/gems/4.1.0/gems/iconv-1.1.0 for inspection.
Results logged to /nix/store/pc432q9hs9s2ahkdzwdabypdl94g69xf-ruby4.1-iconv-1.1.0/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/iconv-1.1.0/gem_make.out</pre>

rubyPackages_4_1.gpgme
<pre>gpgme_n.c: In function &#x27;rb_s_gpgme_op_random_bytes&#x27;:
gpgme_n.c:101:25: error: expected expression before &#x27;struct&#x27;
  101 |   Data_Get_Struct(vctx, struct gpgme_context, ctx)
      |                         ^~~~~~
gpgme_n.c:2395:3: note: in expansion of macro &#x27;UNWRAP_GPGME_CTX&#x27;
 2395 |   UNWRAP_GPGME_CTX(vctx, ctx);
      |   ^~~~~~~~~~~~~~~~
gpgme_n.c: In function &#x27;rb_s_gpgme_op_random_value&#x27;:
gpgme_n.c:101:25: error: expected expression before &#x27;struct&#x27;
  101 |   Data_Get_Struct(vctx, struct gpgme_context, ctx)
      |                         ^~~~~~
gpgme_n.c:2422:3: note: in expansion of macro &#x27;UNWRAP_GPGME_CTX&#x27;
 2422 |   UNWRAP_GPGME_CTX(vctx, ctx);
      |   ^~~~~~~~~~~~~~~~
make: *** [Makefile:251: gpgme_n.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/vqsxamx5a5dryv4iah3xjvph921vqccl-ruby4.1-gpgme-2.0.25/lib/ruby/gems/4.1.0/gems/gpgme-2.0.25 for inspection.
Results logged to /nix/store/vqsxamx5a5dryv4iah3xjvph921vqccl-ruby4.1-gpgme-2.0.25/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/gpgme-2.0.25/gem_make.out</pre>

rubyPackages_4_1.libxml-ruby
<pre>ruby_xml_attr.c:265:14: error: &#x27;struct RTypedData&#x27; has no member named &#x27;dfree&#x27;
  265 |   RDATA(self)-&gt;dfree = NULL;
      |              ^~
ruby_xml_attr.c:266:14: error: &#x27;struct RTypedData&#x27; has no member named &#x27;dmark&#x27;
  266 |   RDATA(self)-&gt;dmark = NULL;
      |              ^~
ruby_xml_attr.c: In function &#x27;rxml_attr_value_get&#x27;:
ruby_xml_attr.c:283:25: error: expected expression before &#x27;xmlAttr&#x27;
  283 |   Data_Get_Struct(self, xmlAttr, xattr);
      |                         ^~~~~~~
ruby_xml_attr.c: In function &#x27;rxml_attr_value_set&#x27;:
ruby_xml_attr.c:305:25: error: expected expression before &#x27;xmlAttr&#x27;
  305 |   Data_Get_Struct(self, xmlAttr, xattr);
      |                         ^~~~~~~
make: *** [Makefile:251: ruby_xml_attr.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/zr5s4g8rxk1d33mahmkgg0xmfymlbr2z-ruby4.1-libxml-ruby-5.0.5/lib/ruby/gems/4.1.0/gems/libxml-ruby-5.0.5 for inspection.
Results logged to /nix/store/zr5s4g8rxk1d33mahmkgg0xmfymlbr2z-ruby4.1-libxml-ruby-5.0.5/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/libxml-ruby-5.0.5/gem_make.out</pre>

rubyPackages_4_1.ncursesw
<pre>  291 | #define rb_define_method(klass, mid, func, arity)           RBIMPL_ANYARGS_DISPATCH_rb_define_method_id((arity), (func))((klass), rb_intern_const(mid), (func), (arity))
      |                                                                                                                                   ^~~~~~~~~~~~~~~
form_wrap.h:63:5: note: in expansion of macro &#x27;rb_define_method&#x27;
   63 |     rb_define_method(class, alt_name, (&amp;rbncurs_c_ ## name), nargs); \
      |     ^~~~~~~~~~~~~~~~
form_wrap.c:1440:3: note: in expansion of macro &#x27;RB_CLASS_METH&#x27;
 1440 |   RB_CLASS_METH(cFIELD, NULL, new_page,0);
      |   ^~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/symbol.h:50:25: note: in a call to function &#x27;rb_intern_const&#x27; declared &#x27;nonnull&#x27;
   50 | #define rb_intern_const rb_intern_const
      |                         ^~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/internal/symbol.h:285:1: note: in expansion of macro &#x27;rb_intern_const&#x27;
  285 | rb_intern_const(const char *str)
      | ^~~~~~~~~~~~~~~
make: *** [Makefile:261: form_wrap.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/7fyn0vcdzrp90r7drykps6iql60007hg-ruby4.1-ncursesw-1.4.13/lib/ruby/gems/4.1.0/gems/ncursesw-1.4.13 for inspection.
Results logged to /nix/store/7fyn0vcdzrp90r7drykps6iql60007hg-ruby4.1-ncursesw-1.4.13/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/ncursesw-1.4.13/gem_make.out</pre>

rubyPackages_4_1.patron
<pre>session_ext.c: In function &#x27;set_options_from_request&#x27;:
session_ext.c:561:9: warning: &#x27;CURLOPT_HTTPPOST&#x27; is deprecated: since 7.56.0. Use CURLOPT_MIMEPOST [-Wdeprecated-declarations]
  561 |         curl_easy_setopt(curl, CURLOPT_HTTPPOST, state-&gt;post);
      |         ^~~~~~~~~~~~~~~~
/nix/store/6847gya62rk340628g2xmr6a3xnvnd3s-curl-8.23.0-dev/include/curl/curl.h:1248:3: note: declared here
 1248 |   CURLOPTDEPRECATED(CURLOPT_HTTPPOST, CURLOPTTYPE_OBJECTPOINT, 24,
      |   ^~~~~~~~~~~~~~~~~
session_ext.c: In function &#x27;cleanup&#x27;:
session_ext.c:856:5: warning: &#x27;curl_formfree&#x27; is deprecated: since 7.56.0. Use curl_mime_free() [-Wdeprecated-declarations]
  856 |     curl_formfree(state-&gt;post);
      |     ^~~~~~~~~~~~~
/nix/store/6847gya62rk340628g2xmr6a3xnvnd3s-curl-8.23.0-dev/include/curl/curl.h:2698:1: note: declared here
 2698 | curl_formfree(struct curl_httppost *form);
      | ^~~~~~~~~~~~~
make: *** [Makefile:251: session_ext.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/bgx88z3f028nc94z744fga7z8nsq0j73-ruby4.1-patron-0.13.4/lib/ruby/gems/4.1.0/gems/patron-0.13.4 for inspection.
Results logged to /nix/store/bgx88z3f028nc94z744fga7z8nsq0j73-ruby4.1-patron-0.13.4/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/patron-0.13.4/gem_make.out</pre>

rubyPackages_4_1.pcaprub
<pre> 1193 |   Data_Get_Struct(self, rbpacket_t, rbpacket);
      |                         ^~~~~~~~~~
pcaprub.c: In function &#x27;rbpacket_length&#x27;:
pcaprub.c:1207:25: error: expected expression before &#x27;rbpacket_t&#x27;
 1207 |   Data_Get_Struct(self, rbpacket_t, rbpacket);
      |                         ^~~~~~~~~~
pcaprub.c: In function &#x27;rbpacket_caplen&#x27;:
pcaprub.c:1220:25: error: expected expression before &#x27;rbpacket_t&#x27;
 1220 |   Data_Get_Struct(self, rbpacket_t, rbpacket);
      |                         ^~~~~~~~~~
pcaprub.c: In function &#x27;rbpacket_data&#x27;:
pcaprub.c:1238:25: error: expected expression before &#x27;rbpacket_t&#x27;
 1238 |   Data_Get_Struct(self, rbpacket_t, rbpacket);
      |                         ^~~~~~~~~~
make: *** [Makefile:251: pcaprub.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/l53ikbrf8rg3m7kx8q99p2p88hc4m5yk-ruby4.1-pcaprub-0.13.3/lib/ruby/gems/4.1.0/gems/pcaprub-0.13.3 for inspection.
Results logged to /nix/store/l53ikbrf8rg3m7kx8q99p2p88hc4m5yk-ruby4.1-pcaprub-0.13.3/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/pcaprub-0.13.3/gem_make.out</pre>

rubyPackages_4_1.ruby-terminfo
<pre>terminfo.c:277:3: warning: &#x27;fd&#x27; is deprecated: rb_io_descriptor [-Wdeprecated-declarations]
  277 |   ret = ioctl(FILENO(fptr), TIOCGWINSZ, &amp;sz);
      |   ^~~
In file included from terminfo.c:33:
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/io.h:306:9: note: declared here
  306 |     int fd;
      |         ^~
terminfo.c: In function &#x27;rt_tiocswinsz&#x27;:
terminfo.c:307:3: warning: &#x27;fd&#x27; is deprecated: rb_io_descriptor [-Wdeprecated-declarations]
  307 |   ret = ioctl(FILENO(fptr), TIOCSWINSZ, &amp;sz);
      |   ^~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/io.h:306:9: note: declared here
  306 |     int fd;
      |         ^~
make: *** [Makefile:258: terminfo.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/yrajia1c5qlfbpwdq48mjijz41dyh4n7-ruby4.1-ruby-terminfo-0.1.1/lib/ruby/gems/4.1.0/gems/ruby-terminfo-0.1.1 for inspection.
Results logged to /nix/store/yrajia1c5qlfbpwdq48mjijz41dyh4n7-ruby4.1-ruby-terminfo-0.1.1/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/ruby-terminfo-0.1.1/gem_make.out</pre>

rubyPackages_4_1.ruby-lxc
<pre> 2040 |     Data_Get_Struct(self, struct container_data, data);
      |                           ^~~~~~
lxc.c: In function &#x27;container_unfreeze&#x27;:
lxc.c:2068:27: error: expected expression before &#x27;struct&#x27;
 2068 |     Data_Get_Struct(self, struct container_data, data);
      |                           ^~~~~~
lxc.c: In function &#x27;container_wait&#x27;:
lxc.c:2116:27: error: expected expression before &#x27;struct&#x27;
 2116 |     Data_Get_Struct(self, struct container_data, args.data);
      |                           ^~~~~~
lxc.c: At top level:
lxc.c:289:1: warning: &#x27;container_free&#x27; defined but not used [-Wunused-function]
  289 | container_free(void *data)
      | ^~~~~~~~~~~~~~
make: *** [Makefile:251: lxc.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/dzx499klh77gc7n23xgpwnszp2c0rkr7-ruby4.1-ruby-lxc-1.2.3/lib/ruby/gems/4.1.0/gems/ruby-lxc-1.2.3 for inspection.
Results logged to /nix/store/dzx499klh77gc7n23xgpwnszp2c0rkr7-ruby4.1-ruby-lxc-1.2.3/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/ruby-lxc-1.2.3/gem_make.out</pre>

rubyPackages_4_1.rugged
<pre>checking for git2.h... yes
creating Makefile

current directory: /nix/store/g38mbjlkw3vr0g9q38n7qk642js8iiaw-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0/ext/rugged
make DESTDIR\= sitearchdir\=./.gem.20261209-64-o0q2rt sitelibdir\=./.gem.20261209-64-o0q2rt clean

current directory: /nix/store/g38mbjlkw3vr0g9q38n7qk642js8iiaw-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0/ext/rugged
make DESTDIR\= sitearchdir\=./.gem.20261209-64-o0q2rt sitelibdir\=./.gem.20261209-64-o0q2rt
compiling rugged.c
rugged.c: In function &#x27;Init_rugged&#x27;:
rugged.c:681:28: error: implicit declaration of function &#x27;Data_Wrap_Struct&#x27;; did you mean &#x27;TypedData_Wrap_Struct&#x27;? [-Wimplicit-function-declaration]
  681 |         rb_mShutdownHook = Data_Wrap_Struct(rb_cObject, NULL, &amp;cleanup_cb, NULL);
      |                            ^~~~~~~~~~~~~~~~
      |                            TypedData_Wrap_Struct
make: *** [Makefile:251: rugged.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/g38mbjlkw3vr0g9q38n7qk642js8iiaw-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/gems/rugged-1.9.0 for inspection.
Results logged to /nix/store/g38mbjlkw3vr0g9q38n7qk642js8iiaw-ruby4.1-rugged-1.9.0/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/rugged-1.9.0/gem_make.out</pre>

rubyPackages_4_1.taglib-ruby
<pre> 5229 |   rb_define_method(SwigClassFileRef.klass, &quot;==&quot;, VALUEFUNC(_wrap_FileRef___eq__), -1);
      |   ^~~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:517:9: note: declared here
  517 |         define(VALUE klass, T mid, type func)
      |         ^~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:641:147: warning: &#x27;static void ruby::backward::cxxanyargs::define_method::driver&lt;T, F&gt;::engine&lt;N, U&gt;::define(VALUE, T, VALUE (*)(...)) [with int N = -1; U = long unsigned int (*)(int, long unsigned int*, long unsigned int); T = const char*; void (* F)(VALUE, T, VALUE (*)(...), int) = rb_define_method; VALUE = long unsigned int; ruby::backward::cxxanyargs::type = long unsigned int(...)]&#x27; is deprecated: use of ANYARGS is deprecated [-Wdeprecated-declarations]
  641 | #define rb_define_method(klass, mid, func, arity)           ::ruby::backward::cxxanyargs::define_method::rb_define_method::specific&lt;arity&gt;::define(klass, mid, func)
      |                                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
taglib_base_wrap.cxx:5230:3: note: in expansion of macro &#x27;rb_define_method&#x27;
 5230 |   rb_define_method(SwigClassFileRef.klass, &quot;close&quot;, VALUEFUNC(_wrap_FileRef_close), -1);
      |   ^~~~~~~~~~~~~~~~
/nix/store/zc1wbx5ss5gzdslpmp3wmqj3llga9k93-ruby-4.1.0-preview2/include/ruby-4.1.0+8/ruby/backward/cxxanyargs.hpp:517:9: note: declared here
  517 |         define(VALUE klass, T mid, type func)
      |         ^~~~~~
make: *** [Makefile:235: taglib_base_wrap.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/4q4p4xxmcsg6sbd8mivaa1jdslfvvfzh-ruby4.1-taglib-ruby-2.0.0/lib/ruby/gems/4.1.0/gems/taglib-ruby-2.0.0 for inspection.
Results logged to /nix/store/4q4p4xxmcsg6sbd8mivaa1jdslfvvfzh-ruby4.1-taglib-ruby-2.0.0/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/taglib-ruby-2.0.0/gem_make.out</pre>

rubyPackages_4_1.uuid4r
<pre>  334 | uuid4r_uuid_v1(argc, argv, self)
      | ^~~~~~~~~~~~~~
uuid4r.c: In function &#x27;uuid4r_uuid_v4&#x27;:
uuid4r.c:355:1: warning: old-style function definition [-Wold-style-definition]
  355 | uuid4r_uuid_v4(argc, argv, self)
      | ^~~~~~~~~~~~~~
uuid4r.c: In function &#x27;uuid4r_uuid_v3&#x27;:
uuid4r.c:376:1: warning: old-style function definition [-Wold-style-definition]
  376 | uuid4r_uuid_v3(argc, argv, self)
      | ^~~~~~~~~~~~~~
uuid4r.c: In function &#x27;uuid4r_uuid_v5&#x27;:
uuid4r.c:400:1: warning: old-style function definition [-Wold-style-definition]
  400 | uuid4r_uuid_v5(argc, argv, self)
      | ^~~~~~~~~~~~~~
make: *** [Makefile:251: uuid4r.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/d48xi0ywx7aivmhk0mbq0k3rdsqvkln0-ruby4.1-uuid4r-0.2.0/lib/ruby/gems/4.1.0/gems/uuid4r-0.2.0 for inspection.
Results logged to /nix/store/d48xi0ywx7aivmhk0mbq0k3rdsqvkln0-ruby4.1-uuid4r-0.2.0/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/uuid4r-0.2.0/gem_make.out</pre>

rubyPackages_4_1.zookeeper
<pre>zkrb.c: In function &#x27;method_client_id&#x27;:
zkrb.c:177:46: error: expected expression before &#x27;zkrb_instance_data_t&#x27;
  177 |   Data_Get_Struct(rb_iv_get(SELF, &quot;@_data&quot;), zkrb_instance_data_t, ZK); \
      |                                              ^~~~~~~~~~~~~~~~~~~~
zkrb.c:933:3: note: in expansion of macro &#x27;FETCH_DATA_PTR&#x27;
  933 |   FETCH_DATA_PTR(self, zk);
      |   ^~~~~~~~~~~~~~
zkrb.c: In function &#x27;method_connected_host&#x27;:
zkrb.c:177:46: error: expected expression before &#x27;zkrb_instance_data_t&#x27;
  177 |   Data_Get_Struct(rb_iv_get(SELF, &quot;@_data&quot;), zkrb_instance_data_t, ZK); \
      |                                              ^~~~~~~~~~~~~~~~~~~~
zkrb.c:959:3: note: in expansion of macro &#x27;FETCH_DATA_PTR&#x27;
  959 |   FETCH_DATA_PTR(self, zk);
      |   ^~~~~~~~~~~~~~
make: *** [Makefile:251: zkrb.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/fdid778w1r90snaczp64mcrwf82aff76-ruby4.1-zookeeper-1.5.5/lib/ruby/gems/4.1.0/gems/zookeeper-1.5.5 for inspection.
Results logged to /nix/store/fdid778w1r90snaczp64mcrwf82aff76-ruby4.1-zookeeper-1.5.5/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/zookeeper-1.5.5/gem_make.out</pre>

rubyPackages_4_1.ruby-libvirt
<pre>      |                                         ^~~~
_libvirt.c: In function &#x27;internal_add_handle_func&#x27;:
_libvirt.c:372:18: error: implicit declaration of function &#x27;Data_Wrap_Struct&#x27;; did you mean &#x27;TypedData_Wrap_Struct&#x27;? [-Wimplicit-function-declaration]
  372 |                  Data_Wrap_Struct(rb_class_of(add_handle), NULL, NULL, cb));
      |                  ^~~~~~~~~~~~~~~~
      |                  TypedData_Wrap_Struct
_libvirt.c: In function &#x27;internal_remove_handle_func&#x27;:
_libvirt.c:450:45: error: expected expression before &#x27;void&#x27;
  450 |             Data_Get_Struct(libvirt_opaque, void *, op);
      |                                             ^~~~
_libvirt.c: In function &#x27;internal_remove_timeout_func&#x27;:
_libvirt.c:546:45: error: expected expression before &#x27;void&#x27;
  546 |             Data_Get_Struct(libvirt_opaque, void *, op);
      |                                             ^~~~
make: *** [Makefile:251: _libvirt.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/pcpvhn36qaydsv63rvvm45q038rpagcz-ruby4.1-ruby-libvirt-0.8.4/lib/ruby/gems/4.1.0/gems/ruby-libvirt-0.8.4 for inspection.
Results logged to /nix/store/pcpvhn36qaydsv63rvvm45q038rpagcz-ruby4.1-ruby-libvirt-0.8.4/lib/ruby/gems/4.1.0/extensions/x86_64-linux/4.1.0+8/ruby-libvirt-0.8.4/gem_make.out</pre>
