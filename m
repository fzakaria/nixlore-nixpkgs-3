From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.3.7 -> 0.3.3.8
Date: Wed, 11 Jul 2018 04:47:44 +0000
Message-ID: <43319.c404043908@nixpkgs.nixlore.dev>
In-Reply-To: <43319@nixpkgs.nixlore.dev>
References: <43319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43319#issuecomment-404043908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43319&attempt_id=3cebe651-13a8-4458-9b93-56e5d3fd6acf)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jsp9yb9bmn566p4mxz3mrpvbx2j5czc0-tor-0.3.3.8/bin 
patching script interpreter paths in /nix/store/jsp9yb9bmn566p4mxz3mrpvbx2j5czc0-tor-0.3.3.8
/nix/store/jsp9yb9bmn566p4mxz3mrpvbx2j5czc0-tor-0.3.3.8/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-tor-0.3.3.8.drv-0 in /nix/store/jsp9yb9bmn566p4mxz3mrpvbx2j5czc0-tor-0.3.3.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/44d5jmhgc8bwszky01nl2x44dwa221nq-tor-0.3.3.8-geoip
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/44d5jmhgc8bwszky01nl2x44dwa221nq-tor-0.3.3.8-geoip
checking for references to /tmp/nix-build-tor-0.3.3.8.drv-0 in /nix/store/44d5jmhgc8bwszky01nl2x44dwa221nq-tor-0.3.3.8-geoip...
/nix/store/jsp9yb9bmn566p4mxz3mrpvbx2j5czc0-tor-0.3.3.8
```
