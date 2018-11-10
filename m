From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caf: 0.16.0 -> 0.16.2
Date: Sat, 10 Nov 2018 16:13:08 +0000
Message-ID: <50185.c437594882@nixpkgs.nixlore.dev>
In-Reply-To: <50185@nixpkgs.nixlore.dev>
References: <50185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50185#issuecomment-437594882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50185&attempt_id=0107e383-48a4-4e81-a878-5f87b2de2928)

Attempted: caf

Partial log (click to expand)
```
-- Installing: /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2/share/caf/tools/caf-run.cpp
-- Installing: /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2/share/caf/tools/caf-vec.cpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2
shrinking /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2/lib/libcaf_io.so.0.16.2
shrinking /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2/lib/libcaf_core.so.0.16.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2/lib
patching script interpreter paths in /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2
checking for references to /build in /nix/store/m8mij8yd485f569v99k75psx92gp7m81-actor-framework-0.16.2...
```
