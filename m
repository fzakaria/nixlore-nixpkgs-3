From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix ncurses compilation error
Date: Sun, 28 Aug 2016 21:34:24 +0000
Message-ID: <17842.c243000912@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842#issuecomment-243000912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch didn't work from here:

```
Error building Sage.

The following package(s) may have failed to build (not necessarily
during this run of 'make all'):

* package: cliquer-1.21.p2
  log file: /tmp/nix-build-sage-6.8.drv-0/sage-6.8/logs/pkgs/cliquer-1.21.p2.log
  build directory: /tmp/nix-build-sage-6.8.drv-0/sage-6.8/local/var/tmp/sage/build/cliquer-1.21.p2

The build directory may contain configuration files and other potentially
helpful information. WARNING: if you now run 'make' again, the build
directory will, by default, be deleted. Set the environment variable
SAGE_KEEP_BUILT_SPKGS to 'yes' to prevent this.

make: *** [Makefile:17: all] Error 1
builder for ‘/nix/store/sj9pwr4r16zkq523swawplv2gi40zs63-sage-6.8.drv’ failed with exit code 2
error: build of ‘/nix/store/sj9pwr4r16zkq523swawplv2gi40zs63-sage-6.8.drv’ failed
```
