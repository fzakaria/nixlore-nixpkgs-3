From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: factor wrapper out into its own file
Date: Wed, 01 Aug 2018 14:06:54 +0000
Message-ID: <43691.c409587139@nixpkgs.nixlore.dev>
In-Reply-To: <43691@nixpkgs.nixlore.dev>
References: <43691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43691#issuecomment-409587139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43691&attempt_id=faf0a3b8-31b9-4fb9-ae2a-d7fce3301bb1)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/irlbkfdj7n5ds80ikbfkjwy0gpl40lv0-termite-13/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/irlbkfdj7n5ds80ikbfkjwy0gpl40lv0-termite-13/bin
patching script interpreter paths in /nix/store/irlbkfdj7n5ds80ikbfkjwy0gpl40lv0-termite-13
checking for references to /build in /nix/store/irlbkfdj7n5ds80ikbfkjwy0gpl40lv0-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/pggr757wmv37491kpqj3i6j0n560w9i8-termite-13-terminfo
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pggr757wmv37491kpqj3i6j0n560w9i8-termite-13-terminfo
checking for references to /build in /nix/store/pggr757wmv37491kpqj3i6j0n560w9i8-termite-13-terminfo...
/nix/store/irlbkfdj7n5ds80ikbfkjwy0gpl40lv0-termite-13
```
