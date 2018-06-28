From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.17.1 -> 2.18.0, round 2
Date: Thu, 28 Jun 2018 12:35:09 +0000
Message-ID: <42575.c401019244@nixpkgs.nixlore.dev>
In-Reply-To: <42575@nixpkgs.nixlore.dev>
References: <42575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42575#issuecomment-401019244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42575&attempt_id=69793247-4876-4e71-95fe-a38e2a585840)

Attempted: git, gitFull

Partial log (click to expand)
```
Files=816, Tests=19219, 216 wallclock secs ( 5.06 usr  1.05 sys + 287.42 cusr 275.58 csys = 569.11 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/7zqshcw39jn3cv8dk5a08rjgl4hl4zxg-git-2.18.0
/nix/store/9c88lp6mwvakckpsf1alh5zp5qs8n7z1-git-2.18.0
```
