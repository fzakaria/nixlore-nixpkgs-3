From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.17.1 -> 2.18.0, round 2
Date: Thu, 28 Jun 2018 13:12:24 +0000
Message-ID: <42575.c401029541@nixpkgs.nixlore.dev>
In-Reply-To: <42575@nixpkgs.nixlore.dev>
References: <42575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42575#issuecomment-401029541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42575&attempt_id=6badfca5-5ac9-49b1-9954-58b128edb123)

Attempted: git, gitFull

Partial log (click to expand)
```
Files=816, Tests=19219, 285 wallclock secs (81.41 usr 17.18 sys + 2735.20 cusr 6858.77 csys = 9692.56 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/lp7rciszywn3jmwmmfprd0g5rjx1bhyi-git-2.18.0
/nix/store/7bs2p7dlq9vdnydsmwwy83hbgbrnj1r5-git-2.18.0
```
