From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating dependencies of neovim
Date: Mon, 30 Apr 2018 01:30:35 +0000
Message-ID: <39696.c385298629@nixpkgs.nixlore.dev>
In-Reply-To: <39696@nixpkgs.nixlore.dev>
References: <39696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39696#issuecomment-385298629
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone explains me how to get around this:
```
ERROR: Command error (job=16): /nix/store/3akdg6ln41i8p8pl73jv5m59fp60qvp7-neovim/bin/nvim-ruby --version                                                                                  
    Output: /nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:88:in `block in materialize': Could not find neovim-0.6.2 in any of the sources
     (Bundler::GemNotFound)      from /nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:82:in `map!'   from /nix/store/bn1g8vrxx1sxkx641xxsdh
    k8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:82:in `materialize'        from /nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/
    definition.rb:170:in `specs'   from /nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/definition.rb:237:in `specs_for'   from /nix/store/bn1g8vrxx1sx
    kx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundler/runtime.rb:20:in `setup'       from /nix/store/bn1g8vrxx1sxkx641xxsdhk8sjbf71rk-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/bundle
    r.rb:109:in `setup'      from /nix/store/3akdg6ln41i8p8pl73jv5m59fp60qvp7-neovim/bin/nvim-ruby:16:in `<main>'                                                                              
  - ERROR: Failed to run: /nix/store/3akdg6ln41i8p8pl73jv5m59fp60qvp7-neovim/bin/nvim-ruby --version
```
