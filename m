From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.13 -> 1.0.14
Date: Thu, 30 Aug 2018 22:05:42 +0000
Message-ID: <45819.c417482408@nixpkgs.nixlore.dev>
In-Reply-To: <45819@nixpkgs.nixlore.dev>
References: <45819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45819#issuecomment-417482408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45819&attempt_id=7724119d-9128-4539-8862-506b1477208e)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14
shrinking /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14/bin/mdp
gzipping man pages under /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14/bin
patching script interpreter paths in /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14
checking for references to /build in /nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14...
/nix/store/35k9i67r8azn7cg30j3zwjdfvi3ap70h-mdp-1.0.14
```
