From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.17.0 -> 2.17.1
Date: Tue, 29 May 2018 22:23:50 +0000
Message-ID: <41223.c392967099@nixpkgs.nixlore.dev>
In-Reply-To: <41223@nixpkgs.nixlore.dev>
References: <41223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41223#issuecomment-392967099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41223&attempt_id=c7d8f9f7-5091-4d93-89f8-810f8a4db5ca)

Attempted: git

Partial log (click to expand)
```
t0050-filesystem.sh                              (Wstat: 256 Tests: 10 Failed: 2)
  Failed tests:  9-10
  Non-zero exit status: 1
Files=802, Tests=18590, 412 wallclock secs ( 6.31 usr  2.91 sys + 1026.82 cusr 1459.25 csys = 2495.29 CPU)
Result: FAIL
make[1]: *** [Makefile:47: prove] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-git-2.17.1.drv-0/git-2.17.1/t'
make: *** [Makefile:2484: test] Error 2
builder for '/nix/store/4hfknim57lgd8iqi7z8j39xh5sr5nlib-git-2.17.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/4hfknim57lgd8iqi7z8j39xh5sr5nlib-git-2.17.1.drv' failed
```
