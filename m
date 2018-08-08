From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 08:12:11 +0000
Message-ID: <44682.c411324679@nixpkgs.nixlore.dev>
In-Reply-To: <44682@nixpkgs.nixlore.dev>
References: <44682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44682#issuecomment-411324679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44682&attempt_id=aca96714-f847-47e4-a855-85008dc63eb8)

Attempted: ttfautohint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2
shrinking /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2/bin/ttfautohintGUI
shrinking /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2/bin/ttfautohint
shrinking /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2/lib/libttfautohint.so.1.0.1
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2/lib  /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2/bin
patching script interpreter paths in /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2
checking for references to /build in /nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2...
postPatchMkspecs
/nix/store/jfi09s6rv8qjmhayv2wapnylcy4jq68a-ttfautohint-1.8.2
```
