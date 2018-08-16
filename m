From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdeep: 2.13 -> 2.14.1
Date: Thu, 16 Aug 2018 13:12:56 +0000
Message-ID: <45114.c413540631@nixpkgs.nixlore.dev>
In-Reply-To: <45114@nixpkgs.nixlore.dev>
References: <45114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45114#issuecomment-413540631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45114&attempt_id=75e3bb81-181d-4e7e-a264-4ff37d0debb2)

Attempted: ssdeep

Partial log (click to expand)
```
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 fuzzy.h edit_dist.h '/nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/include'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/share/man/man1'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 ssdeep.1 '/nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-ssdeep-2.14.1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/lib  /nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1/bin
patching script interpreter paths in /nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1
/nix/store/f7kinqbh740sg45xqczin2i20s847vvf-ssdeep-2.14.1
```
