From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corgi: 0.2.3 -> 0.2.4
Date: Sat, 17 Nov 2018 06:52:01 +0000
Message-ID: <50488.c439593687@nixpkgs.nixlore.dev>
In-Reply-To: <50488@nixpkgs.nixlore.dev>
References: <50488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50488#issuecomment-439593687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50488&attempt_id=56fc3ebe-fa4e-4bd1-9ef2-235c8d446b48)

Attempted: corgi

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin
shrinking /nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin/bin/corgi
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin/bin
patching script interpreter paths in /nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin
checking for references to /build in /nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/2ncfdjd85gb03sh3v76jn4b56z4qm021-corgi-v0.2.4-bin
```
