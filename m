From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.utop: 1.19.3 -> 2.1.0
Date: Thu, 28 Jun 2018 20:57:15 +0000
Message-ID: <42734.c401170928@nixpkgs.nixlore.dev>
In-Reply-To: <42734@nixpkgs.nixlore.dev>
References: <42734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42734#issuecomment-401170928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42734&attempt_id=5171e818-31d8-4fb0-a121-5ca1a576fbbd)

Attempted: ocamlPackages.utop

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/man to /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/share/man
moving /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/doc to /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0
gzipping man pages under /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/lib  /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0/bin
patching script interpreter paths in /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0
checking for references to /build in /nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0...
/nix/store/35argl7w0ww78rfywmqdv8hkqi6yzd15-utop-2.1.0
```
