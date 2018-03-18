From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 19:15:52 +0000
Message-ID: <37309.c374035871@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374035871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37309&attempt_id=25d3acd2-3771-40bd-a3d6-b75d2ff0bb6a)

Attempted: nss

Partial log (click to expand)
```
    2e ba ab e8
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/8sqsf4m72wb478jghsyzmpfrlqhcm61z-nss-3.35/bin to /nix/store/p8nvkzlvsfqpdqfwqzg5mm6nclga3qjw-nss-3.35-tools/bin
rmdir: failed to remove '/nix/store/8sqsf4m72wb478jghsyzmpfrlqhcm61z-nss-3.35': Directory not empty
Moving /nix/store/p8nvkzlvsfqpdqfwqzg5mm6nclga3qjw-nss-3.35-tools/bin/nss-config to /nix/store/bwh528xapwgjzxnxsjbj3fyppxzpawh0-nss-3.35-dev/bin/nss-config
rmdir: failed to remove '/nix/store/p8nvkzlvsfqpdqfwqzg5mm6nclga3qjw-nss-3.35-tools/bin': Directory not empty
Moving /nix/store/8sqsf4m72wb478jghsyzmpfrlqhcm61z-nss-3.35/lib/libcrmf.a to /nix/store/bwh528xapwgjzxnxsjbj3fyppxzpawh0-nss-3.35-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/8sqsf4m72wb478jghsyzmpfrlqhcm61z-nss-3.35/lib': Directory not empty
/nix/store/8sqsf4m72wb478jghsyzmpfrlqhcm61z-nss-3.35
```
