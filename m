From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argp-standalone: init at 1.3
Date: Mon, 12 Nov 2018 04:10:46 +0000
Message-ID: <48738.c437747768@nixpkgs.nixlore.dev>
In-Reply-To: <48738@nixpkgs.nixlore.dev>
References: <48738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48738#issuecomment-437747768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48738&attempt_id=8c3b9772-644c-48fd-a2f2-cec040e22459)

Attempted: argp-standalone

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-argp-standalone-1.3.drv-0/argp-standalone-1.3/testsuite'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-argp-standalone-1.3.drv-0/argp-standalone-1.3/testsuite'
make[1]: Leaving directory '/private/tmp/nix-build-argp-standalone-1.3.drv-0/argp-standalone-1.3/testsuite'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmdkpkn051zarc54vzsc88cbwxh3f2gx-argp-standalone-1.3/lib
patching script interpreter paths in /nix/store/nmdkpkn051zarc54vzsc88cbwxh3f2gx-argp-standalone-1.3
/nix/store/nmdkpkn051zarc54vzsc88cbwxh3f2gx-argp-standalone-1.3
```
