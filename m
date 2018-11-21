From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.1 -> 2.19.2
Date: Wed, 21 Nov 2018 18:05:17 +0000
Message-ID: <50884.c440760146@nixpkgs.nixlore.dev>
In-Reply-To: <50884@nixpkgs.nixlore.dev>
References: <50884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50884#issuecomment-440760146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50884&attempt_id=5b65355c-06ae-48ba-8d04-8b12af534420)

Attempted: git

Partial log (click to expand)
```
Files=832, Tests=19459, 2092 wallclock secs ( 6.09 usr  1.86 sys + 885.97 cusr 1001.42 csys = 1895.34 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/private/tmp/nix-build-git-2.19.2.drv-0/git-2.19.2/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/private/tmp/nix-build-git-2.19.2.drv-0/git-2.19.2/t'
make[1]: Leaving directory '/private/tmp/nix-build-git-2.19.2.drv-0/git-2.19.2/t'
/nix/store/r26d89jnb2jfsms6zad22r6kcd3h7xls-git-2.19.2
```
