From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] git: 2.17.1 -> 2.18.0
Date: Fri, 22 Jun 2018 15:39:25 +0000
Message-ID: <42376.c399484692@nixpkgs.nixlore.dev>
In-Reply-To: <42376@nixpkgs.nixlore.dev>
References: <42376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42376#issuecomment-399484692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42376&attempt_id=b7ac91cb-05f6-42df-b603-942e33d70735)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=815, Tests=19066, 492 wallclock secs ( 4.72 usr  0.96 sys + 271.54 cusr 269.48 csys = 546.70 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/lnd7m264dhckk7bp3h196n1vwg8j5mvp-git-2.18.0
```
