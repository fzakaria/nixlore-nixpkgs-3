From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.1 -> 2.19.2
Date: Wed, 21 Nov 2018 17:28:29 +0000
Message-ID: <50884.c440748499@nixpkgs.nixlore.dev>
In-Reply-To: <50884@nixpkgs.nixlore.dev>
References: <50884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50884#issuecomment-440748499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50884&attempt_id=72f07591-0f17-492d-8f73-f34eee566665)

Attempted: git

Partial log (click to expand)
```
Files=832, Tests=19442, 152 wallclock secs (10.51 usr 68.34 sys + 572.67 cusr 5750.95 csys = 6402.47 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.2/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.2/t'
make[1]: Leaving directory '/build/git-2.19.2/t'
/nix/store/198cyn3szyim6yhfjx1bpcmcv2321va8-git-2.19.2
```
