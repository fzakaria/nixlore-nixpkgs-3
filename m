From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.2 -> 2.9.3
Date: Mon, 29 Jan 2018 17:22:16 +0000
Message-ID: <34389.r92284496@nixpkgs.nixlore.dev>
In-Reply-To: <34389@nixpkgs.nixlore.dev>
References: <34389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34389#pullrequestreview-92284496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34389)

Partial log (click to expand)
```
shrinking /nix/store/mhpcb468iadpqiaz5zj6m4cjxjn31xwd-nano-2.9.3/bin/nano
gzipping man pages under /nix/store/mhpcb468iadpqiaz5zj6m4cjxjn31xwd-nano-2.9.3/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhpcb468iadpqiaz5zj6m4cjxjn31xwd-nano-2.9.3/bin
patching script interpreter paths in /nix/store/mhpcb468iadpqiaz5zj6m4cjxjn31xwd-nano-2.9.3
checking for references to /build in /nix/store/mhpcb468iadpqiaz5zj6m4cjxjn31xwd-nano-2.9.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/wpdr92159n8hv9k355w9lnyxqvzia2b0-nano-2.9.3-info
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wpdr92159n8hv9k355w9lnyxqvzia2b0-nano-2.9.3-info
checking for references to /build in /nix/store/wpdr92159n8hv9k355w9lnyxqvzia2b0-nano-2.9.3-info...
```
