From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 23:02:34 +0000
Message-ID: <46501.c420089475@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420089475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=20557cfe-86c9-42d4-b219-be4288d0e251)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
/nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0/bin/fc_solve_find_index_s2ints.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0/bin/make_pysol_freecell_board.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0/bin/find-freecell-deal-index.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0/bin/transpose-freecell-board.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0...
/nix/store/186wzz4r3i4rkai54cbqli1k5ymls1y8-freecell-solver-4.18.0
/nix/store/kn3g94dn8vqn97bi8d6wjf1jg2giz8zr-perl5.28.0-HTML-FormHandler-0.40068
/nix/store/5zmrv7q17af4x7v65v82vx09qm6iz1v5-perl5.22.4-Test-Magpie-0.11
/nix/store/chfr92xa4zjrld5psacbfx0z79yhv6cw-perl5.26.2-Catalyst-Runtime-5.90118
/nix/store/db1q3whxkswfbqgh6ac6vn4pq80b7ms8-perl5.24.4-Net-CoverArtArchive-1.02
```
