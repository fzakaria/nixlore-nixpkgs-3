From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.19.0
Date: Mon, 17 Sep 2018 08:38:43 +0000
Message-ID: <46723.c421928929@nixpkgs.nixlore.dev>
In-Reply-To: <46723@nixpkgs.nixlore.dev>
References: <46723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46723#issuecomment-421928929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46723&attempt_id=78c501e5-d640-4120-82c0-a075dc2c4504)

Attempted: gitAndTools.gitFull

Partial log (click to expand)
```
Files=827, Tests=19525, 252 wallclock secs ( 5.76 usr  0.96 sys + 341.91 cusr 322.32 csys = 670.95 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.0/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.0/t'
make[1]: Leaving directory '/build/git-2.19.0/t'
/nix/store/byxwipj3449gd5df7v1bamgpd1ldwvx2-git-2.19.0
```
