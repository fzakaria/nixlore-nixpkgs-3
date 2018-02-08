From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heaptrack: 2017-10-30 -> 2018-01-28, enable chart goodness
Date: Thu, 08 Feb 2018 03:08:18 +0000
Message-ID: <34723.c363988524@nixpkgs.nixlore.dev>
In-Reply-To: <34723@nixpkgs.nixlore.dev>
References: <34723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34723#issuecomment-363988524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34723&attempt_id=8cce8c74-2705-4535-a6b6-30ca311f02a4)

Partial log (click to expand)
```
shrinking /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/lib/heaptrack/libheaptrack_preload.so
shrinking /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/bin/heaptrack_gui
shrinking /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/bin/heaptrack_print
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/lib  /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/bin
patching script interpreter paths in /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28
/nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28/bin/heaptrack: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28...
postPatchMkspecs
/nix/store/sqafcnawyxcpgbf3a9lh5fj6gk8grzmw-heaptrack-2018-01-28
```
