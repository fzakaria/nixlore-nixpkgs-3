From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 01:10:34 +0000
Message-ID: <50374.c438878336@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438878336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50374&attempt_id=69d1b7dd-7b1c-4196-9bc6-c3f144abc140)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
Generate a DSA key pair ...
Moving /nix/store/bjlyfflrqy1ygw2p6b5l8n7ycf8a07f8-nss-3.40/bin to /nix/store/48i9i7ra4d1h5w47jwcb1rigz1znbak3-nss-3.40-tools/bin
rmdir: failed to remove '/nix/store/bjlyfflrqy1ygw2p6b5l8n7ycf8a07f8-nss-3.40': Directory not empty
Moving /nix/store/48i9i7ra4d1h5w47jwcb1rigz1znbak3-nss-3.40-tools/bin/nss-config to /nix/store/88bz5fvdny9kpflswsm54cqx7j60vnm9-nss-3.40-dev/bin/nss-config
rmdir: failed to remove '/nix/store/48i9i7ra4d1h5w47jwcb1rigz1znbak3-nss-3.40-tools/bin': Directory not empty
Moving /nix/store/bjlyfflrqy1ygw2p6b5l8n7ycf8a07f8-nss-3.40/lib/libcrmf.a to /nix/store/88bz5fvdny9kpflswsm54cqx7j60vnm9-nss-3.40-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/bjlyfflrqy1ygw2p6b5l8n7ycf8a07f8-nss-3.40/lib': Directory not empty
/nix/store/g8n7drgbnhfxbbjphkavbkzgb63yww79-libpng-apng-1.6.35
/nix/store/bjlyfflrqy1ygw2p6b5l8n7ycf8a07f8-nss-3.40
/nix/store/3zylldmwy2sn3yfdcgb90pmrhpjds6m3-sqlite-3.25.3-bin
```
