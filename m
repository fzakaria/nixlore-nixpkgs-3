From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgpatchtools: init at 0.3
Date: Sun, 25 Feb 2018 16:24:09 +0000
Message-ID: <35552.c368322593@nixpkgs.nixlore.dev>
In-Reply-To: <35552@nixpkgs.nixlore.dev>
References: <35552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35552#issuecomment-368322593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35552&attempt_id=90dff4f2-8252-440e-a748-7d074510cda1)

Partial log (click to expand)
```
make[1]: *** [Makefile:28: bspatch.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-imgpatchtools-0.3.drv-0/source/applypatch'
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: line 1: cd: android-base: No such file or directory
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: line 1: cd: edify: No such file or directory
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: line 1: cd: minzip: No such file or directory
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: line 1: cd: otafault: No such file or directory
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: line 1: cd: blockimg: No such file or directory
make: *** [Makefile:31: sub] Error 1
builder for '/nix/store/bayjryya5rjzhrvb4ikdd1pp0hh9zvj2-imgpatchtools-0.3.drv' failed with exit code 2
error: build of '/nix/store/bayjryya5rjzhrvb4ikdd1pp0hh9zvj2-imgpatchtools-0.3.drv' failed
```
