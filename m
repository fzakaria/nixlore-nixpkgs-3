From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: unstable-2018-01-01 -> 2018-04-16
Date: Thu, 23 Aug 2018 23:20:58 +0000
Message-ID: <45522.c415603496@nixpkgs.nixlore.dev>
In-Reply-To: <45522@nixpkgs.nixlore.dev>
References: <45522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45522#issuecomment-415603496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45522&attempt_id=600b28fa-7cc8-44e2-80c2-3a332fba1134)

Attempted: distrho

Partial log (click to expand)
```
shrinking /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib/lv2/HiReSam.lv2/HiReSam.so
shrinking /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib/lv2/ReFine.lv2/ReFine.so
shrinking /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib/lv2/drumsynth.lv2/drumsynth.so
shrinking /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib/lv2/TAL-Filter-2.lv2/TAL-Filter-2.so
shrinking /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib/lv2/TAL-Vocoder-2.lv2/TAL-Vocoder-2.so
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/lib  /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16/bin
patching script interpreter paths in /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16
checking for references to /build in /nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16...
/nix/store/kjngmib3nxjp9fks4bgnl8jh5mmpqkc2-distrho-ports-2018-04-16
```
