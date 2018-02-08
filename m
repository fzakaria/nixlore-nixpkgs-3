From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix on darwin
Date: Thu, 08 Feb 2018 20:22:19 +0000
Message-ID: <34685.c364236691@nixpkgs.nixlore.dev>
In-Reply-To: <34685@nixpkgs.nixlore.dev>
References: <34685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34685#issuecomment-364236691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34685&attempt_id=a52ff8eb-8209-436f-96be-b876d8eebd45)

Partial log (click to expand)
```
'include/v8-testing.h' -> '/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/include/v8-testing.h'
'include/v8.h' -> '/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/include/v8.h'
'include/v8stdint.h' -> '/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/include/v8stdint.h'
'include/v8-debug.h' -> '/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/include/v8-debug.h'
'include/v8-profiler.h' -> '/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/include/v8-profiler.h'
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/lib  /nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11/bin
patching script interpreter paths in /nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11
/nix/store/bsibdfvx0pmhh9bi9k6fc83s3byg89hp-v8-3.16.14.11
```
