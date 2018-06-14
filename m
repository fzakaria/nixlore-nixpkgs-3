From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloox: 1.0.20 -> 1.0.21
Date: Thu, 14 Jun 2018 15:41:39 +0000
Message-ID: <42017.c397341527@nixpkgs.nixlore.dev>
In-Reply-To: <42017@nixpkgs.nixlore.dev>
References: <42017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42017#issuecomment-397341527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42017&attempt_id=f73706db-2e60-4877-b64c-6c89b40da9d4)

Attempted: gloox

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gloox-1.0.21'
make[1]: Leaving directory '/build/gloox-1.0.21'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21
shrinking /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21/lib/libgloox.so.17.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21/lib  /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21/bin
patching script interpreter paths in /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21
/nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21/bin/gloox-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3h6mcsmnb380ljpkrmm546n0j23wh6sw-gloox-1.0.21...
```
