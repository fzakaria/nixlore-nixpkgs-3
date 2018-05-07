From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sakura: 3.5.0 -> 3.6.0
Date: Mon, 07 May 2018 04:27:03 +0000
Message-ID: <40064.c386954210@nixpkgs.nixlore.dev>
In-Reply-To: <40064@nixpkgs.nixlore.dev>
References: <40064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40064#issuecomment-386954210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40064&attempt_id=5e05c17e-bac7-4777-b394-10a12b3ff427)

Attempted: sakura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0
shrinking /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0/bin/.sakura-wrapped
gzipping man pages under /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0/bin
patching script interpreter paths in /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0
checking for references to /build in /nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0...
/nix/store/rhb08ipw2lb5m3n6k5yizfxyy87gzi8j-sakura-3.6.0
```
