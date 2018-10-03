From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.6 -> 2.7
Date: Wed, 03 Oct 2018 20:58:42 +0000
Message-ID: <47805.c426800497@nixpkgs.nixlore.dev>
In-Reply-To: <47805@nixpkgs.nixlore.dev>
References: <47805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47805#issuecomment-426800497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47805&attempt_id=66922dfa-4e7d-4b03-9508-073a2042d0ac)

Attempted: fossil

Partial log (click to expand)
```
mkdir -p /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7/bin
cp fossil /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7
shrinking /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7/bin/fossil
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7/bin
patching script interpreter paths in /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7
checking for references to /build in /nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7...
/nix/store/50av1l8s3d3gq53fk3hjn9dr2hwx6z9d-fossil-2.7
```
