From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Tue, 23 Oct 2018 08:49:40 +0000
Message-ID: <48862.c432156350@nixpkgs.nixlore.dev>
In-Reply-To: <48862@nixpkgs.nixlore.dev>
References: <48862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48862#issuecomment-432156350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48862&attempt_id=d19225a6-27ec-4401-9ca0-b83c1e96a4da)

Attempted: nss

Partial log (click to expand)
```
    3b 97 d4 53
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/bin to /nix/store/7gdsip5zpp8i200agv4246s7s0x7m2q8-nss-3.39-tools/bin
rmdir: failed to remove '/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39': Directory not empty
Moving /nix/store/7gdsip5zpp8i200agv4246s7s0x7m2q8-nss-3.39-tools/bin/nss-config to /nix/store/iyiivh80rga215nzmwsmakz1riam5ddk-nss-3.39-dev/bin/nss-config
rmdir: failed to remove '/nix/store/7gdsip5zpp8i200agv4246s7s0x7m2q8-nss-3.39-tools/bin': Directory not empty
Moving /nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/lib/libcrmf.a to /nix/store/iyiivh80rga215nzmwsmakz1riam5ddk-nss-3.39-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/lib': Directory not empty
/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39
```
