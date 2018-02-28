From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sakura: 3.4.0 -> 3.5.0
Date: Wed, 28 Feb 2018 04:07:18 +0000
Message-ID: <36008.c369115080@nixpkgs.nixlore.dev>
In-Reply-To: <36008@nixpkgs.nixlore.dev>
References: <36008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36008#issuecomment-369115080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36008&attempt_id=49476171-8d6c-4eff-b834-63a8e941ccb0)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0
shrinking /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0/bin/.sakura-wrapped
gzipping man pages under /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0/bin 
patching script interpreter paths in /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0
checking for references to /tmp/nix-build-sakura-3.5.0.drv-0 in /nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0...
/nix/store/7kvykp5j43060lmrkillcd05fml0sg3p-sakura-3.5.0
```
