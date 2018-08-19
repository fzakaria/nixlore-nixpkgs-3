From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubygems: 2.7.6 -> 2.7.7 and update src URL to official HTTPS location
Date: Sun, 19 Aug 2018 15:24:10 +0000
Message-ID: <45275.c414134993@nixpkgs.nixlore.dev>
In-Reply-To: <45275@nixpkgs.nixlore.dev>
References: <45275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45275#issuecomment-414134993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45275&attempt_id=5acb5d1f-abbd-441a-b7a1-948375ef7ee0)

Attempted: ruby_2_3, ruby_2_4, ruby_2_5

Partial log (click to expand)
```
shrinking /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1/lib/libruby.so.2.5.1
shrinking /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1/bin/ruby
gzipping man pages under /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1/lib  /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1/bin
patching script interpreter paths in /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1
checking for references to /build in /nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1...
/nix/store/zvmm6sc0514xp52rf8c8273q2kywwf72-ruby-2.3.7
/nix/store/q2bc62qv62ws93i0q24a6yc13xcrnb3m-ruby-2.4.4
/nix/store/fc4jxydj08gw2f39gm8rml0hjiwp5sj9-ruby-2.5.1
```
