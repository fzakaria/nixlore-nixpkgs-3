From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Fri, 09 Nov 2018 13:35:17 +0000
Message-ID: <49817.c437361024@nixpkgs.nixlore.dev>
In-Reply-To: <49817@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#issuecomment-437361024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49817&attempt_id=24e783fe-f1ba-4460-831e-0c1b7366e383)

Attempted: metasploit

Partial log (click to expand)
```
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendored_thor.rb:8:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/6g99037s460cbv2drh4l7hrny09lc19q-nix-bundle-install.rb:2:in `<main>'
builder for '/nix/store/s9hlgm2iqh4819v91n59c587399fvvlr-ruby2.5.3-metasploit-framework-4.16.1.drv' failed with exit code 1
cannot build derivation '/nix/store/lslxwgbwfr6vk2k9ghszs5j72056qrkd-metasploit-bundler-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p46ls272c0g8xcwfcwfsqkj0j71hahmy-metasploit-framework-4.16.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p46ls272c0g8xcwfcwfsqkj0j71hahmy-metasploit-framework-4.16.1.drv' failed
```
