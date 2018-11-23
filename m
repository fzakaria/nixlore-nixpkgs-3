From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-18.09] backport nss, libpng & sqlite updates
Date: Fri, 23 Nov 2018 19:06:25 +0000
Message-ID: <50963.c441304843@nixpkgs.nixlore.dev>
In-Reply-To: <50963@nixpkgs.nixlore.dev>
References: <50963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50963#issuecomment-441304843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50963&attempt_id=1ba2bf7d-3ac0-445d-9757-a6d1397c1f62)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
Generate a DSA key pair ...
Moving /nix/store/ry4qs1pqpsp7y0x2njv8yqfpmjqr3p36-nss-3.40/bin to /nix/store/gg5lig4kb5hk4hz3lbdqnvlwl2pfp3nb-nss-3.40-tools/bin
rmdir: failed to remove '/nix/store/ry4qs1pqpsp7y0x2njv8yqfpmjqr3p36-nss-3.40': Directory not empty
Moving /nix/store/gg5lig4kb5hk4hz3lbdqnvlwl2pfp3nb-nss-3.40-tools/bin/nss-config to /nix/store/k6a8bgnfgy67mwry99c7z57v2136z794-nss-3.40-dev/bin/nss-config
rmdir: failed to remove '/nix/store/gg5lig4kb5hk4hz3lbdqnvlwl2pfp3nb-nss-3.40-tools/bin': Directory not empty
Moving /nix/store/ry4qs1pqpsp7y0x2njv8yqfpmjqr3p36-nss-3.40/lib/libcrmf.a to /nix/store/k6a8bgnfgy67mwry99c7z57v2136z794-nss-3.40-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/ry4qs1pqpsp7y0x2njv8yqfpmjqr3p36-nss-3.40/lib': Directory not empty
/nix/store/im2rf6hn8pdjqcbs2bf2r6vp8wvzc7qf-libpng-apng-1.6.35
/nix/store/ry4qs1pqpsp7y0x2njv8yqfpmjqr3p36-nss-3.40
/nix/store/dw50s3fy34jj4gvy19m536nh34yq5wi0-sqlite-3.25.3-bin
```
