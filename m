From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:31:08 +0000
Message-ID: <37459.c374664922@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374664922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=ddd305e3-1c17-42cc-8129-732622a15894)

Attempted: nix-serve

Partial log (click to expand)
```
  LD     /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/auto/Nix/Store/Store.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0
shrinking /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/auto/Nix/Store/Store.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0/lib
patching script interpreter paths in /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0
checking for references to /build in /nix/store/f3zwzvnrg97s0ls0141jh1ccqdvcs38j-nix-perl-2.0...
cannot build derivation '/nix/store/f85wzs7jfy93n9gy057n7nw5c7ai22vh-nix-serve-0.2-7e09caa.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f85wzs7jfy93n9gy057n7nw5c7ai22vh-nix-serve-0.2-7e09caa.drv' failed
```
