From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.memorycoin: use boost165
Date: Sat, 10 Mar 2018 10:20:55 +0000
Message-ID: <36740.c372019262@nixpkgs.nixlore.dev>
In-Reply-To: <36740@nixpkgs.nixlore.dev>
References: <36740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36740#issuecomment-372019262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36740&attempt_id=c3ce249b-9bc6-4f66-9ae9-219c657ec9d3)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5
shrinking /nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5/bin/memorycoin-qt
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5/bin 
patching script interpreter paths in /nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5
checking for references to /tmp/nix-build-memorycoin-0.8.5.drv-0 in /nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5...
/nix/store/r1kjwrzkzq2rk0c9jkfkcgjb2f7ffyyp-memorycoin-0.8.5
```
