From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: build on all Unix
Date: Mon, 13 Aug 2018 14:10:14 +0000
Message-ID: <44985.c412531382@nixpkgs.nixlore.dev>
In-Reply-To: <44985@nixpkgs.nixlore.dev>
References: <44985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44985#issuecomment-412531382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44985&attempt_id=63ddf6ae-2c45-4d00-9fd8-1d588723a263)

Attempted: siege

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-siege-4.0.4.drv-0/siege-4.0.4/html'
make[1]: Leaving directory '/private/tmp/nix-build-siege-4.0.4.drv-0/siege-4.0.4/html'
post-installation fixup
gzipping man pages under /nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4/bin
patching script interpreter paths in /nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4
/nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4/bin/bombardment: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4/bin/siege.config: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/fb9f227c97ifbw45iqbn9sqdzzv4wn69-siege-4.0.4
```
