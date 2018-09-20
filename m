From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.926 -> 4.002
Date: Thu, 20 Sep 2018 09:47:52 +0000
Message-ID: <46946.c423117668@nixpkgs.nixlore.dev>
In-Reply-To: <46946@nixpkgs.nixlore.dev>
References: <46946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46946#issuecomment-423117668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46946&attempt_id=9846b6b5-daa3-47dc-8e8c-1d9a956d91e8)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/bin/verilator_bin
gzipping man pages under /nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/bin
patching script interpreter paths in /nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002
/nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002...
/nix/store/mdqn2cs7f7qjhry26pc0yvpys91k0mnw-verilator-4.002
```
