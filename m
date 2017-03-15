From: "VictorJava" <VictorJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: 2.6.8 -> 2.6.10
Date: Wed, 15 Mar 2017 21:34:19 +0000
Message-ID: <23902.c286886712@nixpkgs.nixlore.dev>
In-Reply-To: <23902@nixpkgs.nixlore.dev>
References: <23902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23902#issuecomment-286886712
X-GitHub-Login: VictorJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but it is does not work
Ubuntu 16.04

`
+ gem update --system
Latest version currently installed. Aborting.
+ gem -v
2.6.10
+ bundle install --path /home/andriud-build-server/.bundler/vendor/bundle

Fetching gem metadata from https://rubygems.org/.......
Fetching version metadata from https://rubygems.org/..
Fetching dependency metadata from https://rubygems.org/.
Using CFPropertyList 2.3.5
Using i18n 0.7.0
Using json 1.8.6
Using minitest 5.10.1
Using thread_safe 0.3.5
Using addressable 2.3.8
Using ast 2.3.0
Using babosa 1.0.2
Using claide 1.0.1
Using colored 1.2
Using highline 1.7.8
Using safe_yaml 1.0.4
Using unf_ext 0.0.7.2
Using dotenv 2.1.2
Using excon 0.54.0
Using multipart-post 2.0.0
Using bundler 1.14.6
Using gh_inspector 1.0.3
Using jwt 1.5.6
Using little-plugger 1.1.4
Using multi_json 1.12.1
Using memoist 0.15.0
Using os 0.9.6
Using httpclient 2.8.3
Using hurley 0.2
Using mime-types-data 3.2016.0521
Using uber 0.0.15
Using retriable 2.1.0
Using mini_magick 4.5.1
Using multi_xml 0.6.0
Using plist 3.2.0
Using rubyzip 1.2.0
Using security 0.1.3
Using slack-notifier 1.5.1
Using terminal-notifier 1.7.1
Using unicode-display_width 1.1.3
Using word_wrap 1.0.0
Using nanaimo 0.2.3
Using rouge 1.11.1
Using fastlane-plugin-automated_test_emulator_run 1.3.1
Using powerpack 0.1.1
Installing rainbow 2.2.1 with native extensions

Using ruby-progressbar 1.8.1
Using tzinfo 1.2.2
Using fastimage 1.9.0
Using parser 2.3.3.1
Using commander 4.4.3
Using crack 0.4.3
Using unf 0.1.4
Using faraday 0.11.0
Using logging 2.1.0
Using mime-types 3.1
Using representable 2.3.0
Using terminal-table 1.7.3
Using xcpretty 0.2.4
Gem::Ext::BuildError: ERROR: Failed to build gem native extension.

current directory:
/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/gems/rainbow-2.2.1/ext
/home/andriud-build-server/.rvm/rubies/ruby-2.4.0/bin/ruby mkrf_conf.rb

current directory:
/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/gems/rainbow-2.2.1/ext
rake
RUBYARCHDIR=/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/extensions/x86_64-linux/2.4.0/rainbow-2.2.1
RUBYLIBDIR=/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/extensions/x86_64-linux/2.4.0/rainbow-2.2.1
/home/andriud-build-server/.rvm/rubies/ruby-2.4.0/lib/ruby/site_ruby/2.4.0/rubygems.rb:270:in
`find_spec_for_exe': can't find gem rake (>= 0.a) (Gem::GemNotFoundException)
from
/home/andriud-build-server/.rvm/rubies/ruby-2.4.0/lib/ruby/site_ruby/2.4.0/rubygems.rb:298:in
`activate_bin_path'
	from /home/andriud-build-server/.rvm/gems/ruby-2.4.0/bin/rake:22:in `<main>'
from
/home/andriud-build-server/.rvm/gems/ruby-2.4.0/bin/ruby_executable_hooks:15:in
`eval'
from
/home/andriud-build-server/.rvm/gems/ruby-2.4.0/bin/ruby_executable_hooks:15:in
`<main>'

rake failed, exit code 1

Gem files will remain installed in
/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/gems/rainbow-2.2.1
for inspection.
Results logged to
/home/andriud-build-server/.bundler/vendor/bundle/ruby/2.4.0/extensions/x86_64-linux/2.4.0/rainbow-2.2.1/gem_make.out

An error occurred while installing rainbow (2.2.1), and Bundler cannot continue.
Make sure that `gem install rainbow -v '2.2.1'` succeeds before bundling.

`
