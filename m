From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Mon, 22 Oct 2018 20:30:26 +0000
Message-ID: <48414.c431972810@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-431972810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=eb8f9757-b824-4e88-9134-575a51d470b7)

Attempted: libowfat, gatling, opentracker

Partial log (click to expand)
```
shrinking /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15/bin/dl
shrinking /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15/bin/gatling
gzipping man pages under /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15/bin
patching script interpreter paths in /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15
checking for references to /build in /nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15...
/nix/store/l1hfgm900xmgrlxp9qjiars39vni4ri8-libowfat-0.32
/nix/store/g247mj534wbwc894qhicazd7kqngamc8-gatling-0.15
/nix/store/6l6481naszv23xy6dyy6hl4a9nxm5bi1-opentracker-2018-05-26
```
