From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 2.0 -> 2.1
Date: Fri, 23 Nov 2018 23:15:23 +0000
Message-ID: <50968.c441328562@nixpkgs.nixlore.dev>
In-Reply-To: <50968@nixpkgs.nixlore.dev>
References: <50968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50968#issuecomment-441328562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50968&attempt_id=48c25c27-ef24-49b6-a94f-2a7e881abf2d)

Attempted: nnn

Partial log (click to expand)
```
install -m 0644 nnn.1 /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1
shrinking /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1/bin/nnn
gzipping man pages under /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1/bin
patching script interpreter paths in /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1
checking for references to /build in /nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1...
/nix/store/jrsqrvb1hyh333rpwsd698cc064pxni0-nnn-2.1
```
