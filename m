From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.9 -> 0.4.10
Date: Wed, 08 Aug 2018 20:34:48 +0000
Message-ID: <44749.c411543192@nixpkgs.nixlore.dev>
In-Reply-To: <44749@nixpkgs.nixlore.dev>
References: <44749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44749#issuecomment-411543192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44749&attempt_id=1ef92373-6351-4111-b067-77f538178b44)

Attempted: libwps

Partial log (click to expand)
```
shrinking /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/bin/wks2csv
shrinking /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/bin/wps2text
shrinking /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/bin/wps2raw
shrinking /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/bin/wps2html
shrinking /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/lib/libwps-0.4.so.4.0.10
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/lib  /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10/bin
patching script interpreter paths in /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10
checking for references to /build in /nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10...
/nix/store/r29lp1h10vfl5a05b6sa7427s28y99zh-libwps-0.4.10
```
