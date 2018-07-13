From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.1 -> 0.3.0
Date: Fri, 13 Jul 2018 12:47:45 +0000
Message-ID: <43480.c404823481@nixpkgs.nixlore.dev>
In-Reply-To: <43480@nixpkgs.nixlore.dev>
References: <43480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43480#issuecomment-404823481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43480&attempt_id=b36d1084-108b-4d57-bcfa-4977fe079e43)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bubblewrap-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0
shrinking /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0/bin/bwrap
gzipping man pages under /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0/bin
patching script interpreter paths in /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0
checking for references to /build in /nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0...
/nix/store/ff0yl9l0kvv1g20c1bbjb7bjz1myyll2-bubblewrap-0.3.0
```
