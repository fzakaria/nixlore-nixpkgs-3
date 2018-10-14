From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 1.2.9 -> 1.5.0
Date: Sun, 14 Oct 2018 15:25:38 +0000
Message-ID: <48407.c429635427@nixpkgs.nixlore.dev>
In-Reply-To: <48407@nixpkgs.nixlore.dev>
References: <48407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48407#issuecomment-429635427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48407&attempt_id=aa5c1d64-5939-4708-b2ff-96c649ac595f)

Attempted: gotop

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin
shrinking /nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin/bin/gotop
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin/bin
patching script interpreter paths in /nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin
checking for references to /build in /nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/f0y1fqlhy6m3mi4ijfkc7wlqa4fnagnx-gotop-1.5.0-bin
```
