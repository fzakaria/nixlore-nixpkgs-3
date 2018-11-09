From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Fri, 09 Nov 2018 13:38:57 +0000
Message-ID: <49817.c437361974@nixpkgs.nixlore.dev>
In-Reply-To: <49817@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#issuecomment-437361974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49817&attempt_id=cc25a242-05fd-49f8-bba3-0e07f256630e)

Attempted: metasploit

Partial log (click to expand)
```
        from /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2f7gq9vdps2yha7fs1l3ppa99bk20bzq-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendored_thor.rb:8:in `<top (required)>'
        from /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/6g99037s460cbv2drh4l7hrny09lc19q-nix-bundle-install.rb:2:in `<main>'
builder for '/nix/store/ysqqzqc1dgf5h7crk8gs5qwjprld81yj-ruby2.5.3-metasploit-framework-4.16.1.drv' failed with exit code 1
cannot build derivation '/nix/store/27fsj87kzg80dl7qh9rpfvhzfzx3492w-metasploit-bundler-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v2h67hgqkxjd0zgfydqx57p49nla4rx9-metasploit-framework-4.16.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v2h67hgqkxjd0zgfydqx57p49nla4rx9-metasploit-framework-4.16.1.drv' failed
```
