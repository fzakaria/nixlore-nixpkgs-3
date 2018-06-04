From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: build manual with docbook
Date: Mon, 04 Jun 2018 00:23:27 +0000
Message-ID: <41433.c394204623@nixpkgs.nixlore.dev>
In-Reply-To: <41433@nixpkgs.nixlore.dev>
References: <41433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41433#issuecomment-394204623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41433&attempt_id=90dca9a6-3987-449c-b240-383e5d2acb7c)

Attempted: ninja

Partial log (click to expand)
```
[2/2] XSLTPROC doc/manual.html
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2
shrinking /nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2/bin/ninja
strip is /nix/store/vy90v0h0x2brq4i4gn9yw1d7h7bkz3c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2/bin
patching script interpreter paths in /nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2
checking for references to /build in /nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2...
/nix/store/0ylzs4ybpfz3rrr8bwnkm10j506a69lp-ninja-1.8.2
```
