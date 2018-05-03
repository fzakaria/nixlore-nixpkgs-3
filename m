From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable failing test w/musl for now
Date: Thu, 03 May 2018 22:37:23 +0000
Message-ID: <39945.c386457767@nixpkgs.nixlore.dev>
In-Reply-To: <39945@nixpkgs.nixlore.dev>
References: <39945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39945#issuecomment-386457767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39945&attempt_id=ac2ab488-6715-4ff7-9811-03fc787be995)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=801, Tests=18583, 199 wallclock secs (82.98 usr 17.30 sys + 2693.10 cusr 7292.27 csys = 10085.65 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.0/t'
make[1]: Leaving directory '/build/git-2.17.0/t'
/nix/store/3bpai68lhxbg37sy52vw87vv6mi8yff3-git-2.17.0
```
