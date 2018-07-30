From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-top: init at 0.1.0 -> 0.2.0
Date: Mon, 30 Jul 2018 09:16:34 +0000
Message-ID: <44209.c408800047@nixpkgs.nixlore.dev>
In-Reply-To: <44209@nixpkgs.nixlore.dev>
References: <44209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44209#issuecomment-408800047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44209&attempt_id=89a2cd7c-a69b-4d9c-a37b-d14f958fb8c0)

Attempted: nix-top

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0/libexec  /nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0/bin
patching script interpreter paths in /nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0
/nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0/bin/.nix-top-wrapped: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0...
/nix/store/bh9hjljwlj918hmndkyanh2psnirziks-nix-top-0.2.0
```
