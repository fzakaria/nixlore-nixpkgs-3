From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: init at 0.4
Date: Thu, 11 Oct 2018 14:36:23 +0000
Message-ID: <48213.c428979633@nixpkgs.nixlore.dev>
In-Reply-To: <48213@nixpkgs.nixlore.dev>
References: <48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48213#issuecomment-428979633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48213&attempt_id=0c15bfe7-6345-4b98-a879-0bbfa68694ca)

Attempted: lazygit

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin
shrinking /nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin/bin/lazygit
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin/bin
patching script interpreter paths in /nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin
checking for references to /build in /nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/qqisqwqpiz76r1890h0vg9qbahigfwvm-lazygit-0.4-bin
```
