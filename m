From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Wed, 18 Jul 2018 18:47:11 +0000
Message-ID: <43754.c406035340@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-406035340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=901085f7-5379-446a-8bbc-7deb2df4ebe2)

Attempted: lensfun

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95
shrinking /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95/lib/liblensfun.so.0.3.95
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95/lib  /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95/bin
patching script interpreter paths in /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95
/nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95/bin/g-lensfun-update-data: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95...
/nix/store/nmj490izc363yb40n57q84y8s9zp0q1f-lensfun-0.3.95
```
