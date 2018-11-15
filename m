From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 01:08:35 +0000
Message-ID: <50374.c438877931@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438877931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50374&attempt_id=d564cebe-7efa-4c87-bfe8-b09e426b6243)

Attempted: libpng, nss

Partial log (click to expand)
```
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/kdn2yv4dab95w66a5di2ncjwv5bl9sv3-nss-3.40/bin to /nix/store/lnw3d7fpj40mpax93qdmmwl8srayq99c-nss-3.40-tools/bin
rmdir: failed to remove '/nix/store/kdn2yv4dab95w66a5di2ncjwv5bl9sv3-nss-3.40': Directory not empty
Moving /nix/store/lnw3d7fpj40mpax93qdmmwl8srayq99c-nss-3.40-tools/bin/nss-config to /nix/store/6yhdqfyw70bj2jm8g5jp2xlgxblalw06-nss-3.40-dev/bin/nss-config
rmdir: failed to remove '/nix/store/lnw3d7fpj40mpax93qdmmwl8srayq99c-nss-3.40-tools/bin': Directory not empty
Moving /nix/store/kdn2yv4dab95w66a5di2ncjwv5bl9sv3-nss-3.40/lib/libcrmf.a to /nix/store/6yhdqfyw70bj2jm8g5jp2xlgxblalw06-nss-3.40-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/kdn2yv4dab95w66a5di2ncjwv5bl9sv3-nss-3.40/lib': Directory not empty
/nix/store/g8n7drgbnhfxbbjphkavbkzgb63yww79-libpng-apng-1.6.35
/nix/store/kdn2yv4dab95w66a5di2ncjwv5bl9sv3-nss-3.40
```
