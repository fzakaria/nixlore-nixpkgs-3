From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.17.0 -> 2.17.1
Date: Tue, 29 May 2018 22:21:14 +0000
Message-ID: <41223.c392966540@nixpkgs.nixlore.dev>
In-Reply-To: <41223@nixpkgs.nixlore.dev>
References: <41223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41223#issuecomment-392966540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41223&attempt_id=56291783-a712-4e4f-89af-3752f4834b56)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=802, Tests=18597, 199 wallclock secs (86.76 usr 16.14 sys + 2782.32 cusr 7045.59 csys = 9930.81 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.1/t'
make[1]: Leaving directory '/build/git-2.17.1/t'
/nix/store/02nld2hldjjr57xrznvxckwpyzy2xajj-git-2.17.1
```
