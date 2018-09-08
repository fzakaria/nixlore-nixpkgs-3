From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Sat, 08 Sep 2018 07:38:46 +0000
Message-ID: <45045.c419620637@nixpkgs.nixlore.dev>
In-Reply-To: <45045@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#issuecomment-419620637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45045&attempt_id=412598ee-6eb4-4923-968a-60029fd4460f)

Attempted: gssdp

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.rygel, gupnp, gupnp-av, gupnp-dlna, gupnp-igd

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:758: test-suite.log] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gssdp-1.0.2.drv-0/gssdp-1.0.2/tests'
make[2]: *** [Makefile:866: check-TESTS] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gssdp-1.0.2.drv-0/gssdp-1.0.2/tests'
make[1]: *** [Makefile:944: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gssdp-1.0.2.drv-0/gssdp-1.0.2/tests'
make: *** [Makefile:514: check-recursive] Error 1
builder for '/nix/store/8pm7myi76vm0c1rgg0kqkzqnvsx2m471-gssdp-1.0.2.drv' failed with exit code 2
error: build of '/nix/store/8pm7myi76vm0c1rgg0kqkzqnvsx2m471-gssdp-1.0.2.drv' failed
```
