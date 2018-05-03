From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable failing test w/musl for now
Date: Thu, 03 May 2018 21:27:28 +0000
Message-ID: <39945.c386441989@nixpkgs.nixlore.dev>
In-Reply-To: <39945@nixpkgs.nixlore.dev>
References: <39945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39945#issuecomment-386441989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39945&attempt_id=5f1bf118-3a7e-4c41-bcad-04b430f15a93)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=801, Tests=18583, 411 wallclock secs ( 4.44 usr  0.90 sys + 257.57 cusr 253.39 csys = 516.30 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.0/t'
make[1]: Leaving directory '/build/git-2.17.0/t'
/nix/store/nfgv8hwa4dsyqw4skqfqjprm7zwzbyya-git-2.17.0
```
