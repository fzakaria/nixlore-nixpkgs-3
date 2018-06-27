From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-hackage2nix: language-puppet
Date: Wed, 27 Jun 2018 12:35:50 +0000
Message-ID: <42612.c400656231@nixpkgs.nixlore.dev>
In-Reply-To: <42612@nixpkgs.nixlore.dev>
References: <42612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42612#issuecomment-400656231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42612&attempt_id=96cda821-758f-4f83-bbf6-bc66ecb2237f)

Attempted: haskellPackages.language-puppet

Partial log (click to expand)
```
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-language-puppet-1.3.18.drv-0/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-language-puppet-1.3.18.drv-0/Main.o )
Linking Setup ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
builder for '/nix/store/k4321pcdn41ld6585xps3hz6b33vxzac-language-puppet-1.3.18.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/k4321pcdn41ld6585xps3hz6b33vxzac-language-puppet-1.3.18.drv' failed
```
