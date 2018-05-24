From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.5 -> 3.6
Date: Thu, 24 May 2018 23:55:04 +0000
Message-ID: <41064.c391900648@nixpkgs.nixlore.dev>
In-Reply-To: <41064@nixpkgs.nixlore.dev>
References: <41064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41064#issuecomment-391900648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41064&attempt_id=1e337e46-1c75-4262-86af-bde98820af70)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6
gzipping man pages under /nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6/bin
patching script interpreter paths in /nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6
/nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6...
/nix/store/lmnn07fvlmdm6swydihrv171i84mfknr-googler-3.6
```
