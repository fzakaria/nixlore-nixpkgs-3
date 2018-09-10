From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 23:27:55 +0000
Message-ID: <46501.c420094112@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420094112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46501&attempt_id=da98638a-da8b-4f1b-9f3e-96b49025c728)

Attempted: freecell-solver, perl528Packages.HTMLFormHandler, perl522Packages.TestMagpie, perl526Packages.CatalystRuntime, perl524Packages.NetCoverArtArchive

Partial log (click to expand)
```
/nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0/bin/fc_solve_find_index_s2ints.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0/bin/make_pysol_freecell_board.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0/bin/find-freecell-deal-index.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0/bin/transpose-freecell-board.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0...
/nix/store/47lqv2zd9dflw2ar1w3gzqx2hfprj3w9-freecell-solver-4.18.0
/nix/store/j4fi5xprkv2i6iyalp2vis30gpliz1ad-perl5.28.0-HTML-FormHandler-0.40068
/nix/store/q24g1vrbw197c94balfflk6xkgq00wgg-perl5.22.4-Test-Magpie-0.11
/nix/store/0ckz7hd7kr70m04zgf76hsp2g41297fj-perl5.26.2-Catalyst-Runtime-5.90118
/nix/store/ilydd9cl9wgvbrg8cjhvqavqwl7q5731-perl5.24.4-Net-CoverArtArchive-1.02
```
