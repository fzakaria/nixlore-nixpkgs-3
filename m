From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.0 -> 2.19.1, security fix
Date: Fri, 05 Oct 2018 20:17:59 +0000
Message-ID: <47928.c427486804@nixpkgs.nixlore.dev>
In-Reply-To: <47928@nixpkgs.nixlore.dev>
References: <47928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47928#issuecomment-427486804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47928&attempt_id=0ce23bf6-87ae-4987-b73a-610d03a86aa7)

Attempted: git

Partial log (click to expand)
```
t7505-prepare-commit-msg-hook.sh                 (Wstat: 256 Tests: 21 Failed: 1)
  Failed test:  15
  Non-zero exit status: 1
Files=828, Tests=19393, 1094 wallclock secs ( 4.84 usr  1.69 sys + 677.29 cusr 692.78 csys = 1376.60 CPU)
Result: FAIL
make[1]: *** [Makefile:52: prove] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-git-2.19.1.drv-0/git-2.19.1/t'
make: *** [Makefile:2641: test] Error 2
builder for '/nix/store/bvskg1mlz6hxgp7xs8xdsxa3amvivgmk-git-2.19.1.drv' failed with exit code 2
error: build of '/nix/store/bvskg1mlz6hxgp7xs8xdsxa3amvivgmk-git-2.19.1.drv' failed
```
