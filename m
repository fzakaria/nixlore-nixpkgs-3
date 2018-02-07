From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set configureFlags and checkFlags at nix level, also fix cross
Date: Wed, 07 Feb 2018 02:30:52 +0000
Message-ID: <34689.c363635927@nixpkgs.nixlore.dev>
In-Reply-To: <34689@nixpkgs.nixlore.dev>
References: <34689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34689#issuecomment-363635927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34689&attempt_id=9b7c10b7-c0d3-4169-af12-a5f5cc287d5e)

Partial log (click to expand)
```
shrinking /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/lib/zsh/5.4.2/zsh/rlimits.so
shrinking /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/bin/zsh
shrinking /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/bin/zsh-5.4.2
gzipping man pages under /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/lib  /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/bin
patching script interpreter paths in /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2
/nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2/share/zsh/5.4.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2...
/nix/store/9qbdqjxnqfx4hccdabkxakvh13f85a0z-zsh-5.4.2
```
