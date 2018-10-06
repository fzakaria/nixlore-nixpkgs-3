From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Sat, 06 Oct 2018 17:34:07 +0000
Message-ID: <47609.c427592471@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-427592471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=de8bd2e8-d928-42d4-9054-ca8970a45075)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking /nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
shrinking /nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin/bin/ark
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin/bin
patching script interpreter paths in /nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin
checking for references to /build in /nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin...
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/inwbxff3x5dkixcpvbzz83bma0ly2xyg-heptio-ark-0.9.6-bin
```
