From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Fri, 09 Nov 2018 13:38:47 +0000
Message-ID: <49817.c437361920@nixpkgs.nixlore.dev>
In-Reply-To: <49817@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#issuecomment-437361920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49817&attempt_id=5c9f1cd0-e6b1-4d11-bfed-8d0ba96aec87)

Attempted: metasploit

Partial log (click to expand)
```
        from /nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/5g8di5ch5vw05fgg3xvn9mni52vz39lr-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendored_thor.rb:8:in `<top (required)>'
        from /nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/6g99037s460cbv2drh4l7hrny09lc19q-nix-bundle-install.rb:2:in `<main>'
builder for '/nix/store/hma4j396x9lm5pnvp5xkd435a8blwy9v-ruby2.5.3-metasploit-framework-4.16.1.drv' failed with exit code 1
cannot build derivation '/nix/store/w9dbpz81l60hqsdvk1vx6rpvdm2bxxxq-metasploit-bundler-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/84najw603rjbyrcg2ii8vbyx9hs5avsg-metasploit-framework-4.16.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/84najw603rjbyrcg2ii8vbyx9hs5avsg-metasploit-framework-4.16.1.drv' failed
```
