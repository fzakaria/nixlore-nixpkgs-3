From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.1 -> 0.1.2
Date: Wed, 21 Mar 2018 06:54:29 +0000
Message-ID: <37537.c374847355@nixpkgs.nixlore.dev>
In-Reply-To: <37537@nixpkgs.nixlore.dev>
References: <37537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37537#issuecomment-374847355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37537&attempt_id=5e33da2c-1f89-4ff2-8678-3d95fb6f9c9d)

Attempted: openrct2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2
shrinking /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2/bin/openrct2
shrinking /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2/bin/openrct2-cli
gzipping man pages under /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2/lib  /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2/bin
patching script interpreter paths in /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2
checking for references to /build in /nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2...
/nix/store/qza712wxad8v4scd06gb2jisl0cl9vf6-openrct2-0.1.2
```
