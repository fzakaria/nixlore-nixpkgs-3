From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.8.5 -> 0.8.6
Date: Mon, 26 Feb 2018 06:42:17 +0000
Message-ID: <35629.c368405158@nixpkgs.nixlore.dev>
In-Reply-To: <35629@nixpkgs.nixlore.dev>
References: <35629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35629#issuecomment-368405158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35629&attempt_id=3cd6f679-9c46-4b7b-9205-5afc67c72f29)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6
shrinking /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6/bin/ddcutil
shrinking /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6/lib/libddcutil.so.0.0.0
gzipping man pages under /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6/lib  /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6/bin
patching script interpreter paths in /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6
checking for references to /build in /nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6...
/nix/store/pr4hij9qkfx3j1mlgfknlm6qygcn8k97-ddcutil-0.8.6
```
