From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Sat, 03 Nov 2018 06:02:12 +0000
Message-ID: <49668.c435563525@nixpkgs.nixlore.dev>
In-Reply-To: <49668@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#issuecomment-435563525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49668&attempt_id=8d894d9e-62ff-4ba5-9027-d89b5404e759)

Attempted: stern

Partial log (click to expand)
```
github.com/wercker/stern
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x3il84l3p9rsygn3fpgp6z6svfd7blib-stern-1.10.0-bin
shrinking /nix/store/x3il84l3p9rsygn3fpgp6z6svfd7blib-stern-1.10.0-bin/bin/stern
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3il84l3p9rsygn3fpgp6z6svfd7blib-stern-1.10.0-bin/bin
patching script interpreter paths in /nix/store/x3il84l3p9rsygn3fpgp6z6svfd7blib-stern-1.10.0-bin
checking for references to /build in /nix/store/x3il84l3p9rsygn3fpgp6z6svfd7blib-stern-1.10.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
```
