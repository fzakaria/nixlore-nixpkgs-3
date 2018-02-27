From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: 2017.0.0 -> 2018.0.0
Date: Tue, 27 Feb 2018 03:57:50 +0000
Message-ID: <35728.c368739559@nixpkgs.nixlore.dev>
In-Reply-To: <35728@nixpkgs.nixlore.dev>
References: <35728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35728#issuecomment-368739559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35728&attempt_id=56c19e26-bb9d-4405-9bc8-cb02c28411ca)

Partial log (click to expand)
```
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/bin/.checkpto-wrapped
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib/hugin/libhuginbasewx.so.0.0
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib/hugin/libceleste.so.0.0
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib/hugin/libicpfindlib.so.0.0
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib/hugin/libhuginbase.so.0.0
shrinking /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib/hugin/liblocalfeatures.so.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/lib  /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0/bin 
patching script interpreter paths in /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0
checking for references to /tmp/nix-build-hugin-2018.0.0.drv-0 in /nix/store/6knfac5rmb7yigrf82az7yrb4y27lrfn-hugin-2018.0.0...
```
