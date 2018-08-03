From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldr: add support for darwin
Date: Fri, 03 Aug 2018 04:46:13 +0000
Message-ID: <44384.c410143225@nixpkgs.nixlore.dev>
In-Reply-To: <44384@nixpkgs.nixlore.dev>
References: <44384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44384#issuecomment-410143225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44384&attempt_id=75102c4b-8e43-4156-bc9b-5c3e322e9f91)

Attempted: tldr

Partial log (click to expand)
```
install man/tldr.1 /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0
shrinking /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0/bin/tldr
gzipping man pages under /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0/bin
patching script interpreter paths in /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0
checking for references to /build in /nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0...
/nix/store/i30gjdljvb7hl6ylq6bca27swphlmsj1-tldr-1.3.0
```
