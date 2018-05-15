From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-{ups,nwc}-health: update to release versions
Date: Tue, 15 May 2018 16:20:44 +0000
Message-ID: <40541.c389227352@nixpkgs.nixlore.dev>
In-Reply-To: <40541@nixpkgs.nixlore.dev>
References: <40541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40541#issuecomment-389227352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40541&attempt_id=860ccff0-8715-4bd1-a87a-b2099bdfbc5d)

Attempted: check-ups-health

The following builds were skipped because they don't evaluate on x86_64-linux: check-npc-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_ups_health-2.8.2.2'
make[1]: Leaving directory '/build/check_ups_health-2.8.2.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2/libexec  /nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2/bin
patching script interpreter paths in /nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2
checking for references to /build in /nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2...
/nix/store/gx335gkgw99iwkxdvr8vs6g2y1ikb0x1-check_ups_health-2.8.2.2
```
