From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.19.0
Date: Mon, 17 Sep 2018 09:11:59 +0000
Message-ID: <46723.c421938040@nixpkgs.nixlore.dev>
In-Reply-To: <46723@nixpkgs.nixlore.dev>
References: <46723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46723#issuecomment-421938040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46723&attempt_id=48235e6b-4a79-41ac-8b0f-13da4c06f612)

Attempted: git

Partial log (click to expand)
```
Files=826, Tests=19367, 225 wallclock secs ( 5.56 usr  1.04 sys + 319.82 cusr 306.51 csys = 632.93 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.0/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.0/t'
make[1]: Leaving directory '/build/git-2.19.0/t'
/nix/store/khy0660v0mpy5z6r5ykmz7vhi7a1almv-git-2.19.0
```
