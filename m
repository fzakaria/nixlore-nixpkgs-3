From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.25.1 -> 5.25.2
Date: Wed, 06 Jun 2018 07:02:48 +0000
Message-ID: <41535.c394962585@nixpkgs.nixlore.dev>
In-Reply-To: <41535@nixpkgs.nixlore.dev>
References: <41535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41535#issuecomment-394962585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41535&attempt_id=bfb1dff1-7f63-4cc8-a5db-2f9980fc7c50)

Attempted: monit

Partial log (click to expand)
```
make[1]: Leaving directory '/build/monit-5.25.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2
shrinking /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2/bin/monit
gzipping man pages under /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2/bin
patching script interpreter paths in /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2
checking for references to /build in /nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2...
/nix/store/caj9d63krqi4giimb6k531c8smmmb42d-monit-5.25.2
```
