From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sun, 12 Apr 2020 16:26:26 +0000
Message-ID: <85001.c612641366@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612641366
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Running cmake version 3.16.5
-- --------FindRuby.cmake debug------------
-- _RUBY_POSSIBLE_EXECUTABLE_NAMES: ruby;ruby2.4;ruby24;ruby2.3;ruby23;ruby2.2;ruby22;ruby2.1;ruby21;ruby2.0;ruby20;ruby1.9;ruby19;ruby1.8;ruby18
-- _RUBY_POSSIBLE_LIB_NAMES: ruby;ruby-static;ruby2.6;ruby26;ruby-2.6;ruby-2.6.6
-- RUBY_ARCH_DIR: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/lib/ruby/2.6.0/x86_64-linux
-- RUBY_HDR_DIR: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/include/ruby-2.6.0
-- RUBY_POSSIBLE_LIB_DIR: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/lib
-- Found RUBY_VERSION: "2.6.6" , short: "2.6", nodot: "26"
-- _RUBY_REQUIRED_VARS: RUBY_EXECUTABLE;RUBY_INCLUDE_DIR;RUBY_LIBRARY;RUBY_CONFIG_INCLUDE_DIR
-- RUBY_EXECUTABLE: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/bin/ruby
-- RUBY_LIBRARY: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/bin/ruby
-- RUBY_INCLUDE_DIR: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/include/ruby-2.6.0
-- RUBY_CONFIG_INCLUDE_DIR: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/include/ruby-2.6.0/x86_64-linux
-- --------------------
```
