From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispyDoom: 5.2 -> 5.3
Date: Fri, 17 Aug 2018 12:03:24 +0000
Message-ID: <45248.c413844030@nixpkgs.nixlore.dev>
In-Reply-To: <45248@nixpkgs.nixlore.dev>
References: <45248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45248#issuecomment-413844030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45248&attempt_id=fba07380-cbc3-4d4f-acac-13cd431bca77)

Attempted: crispyDoom

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/6vpg2pmpccivgwvpm7398lwk33na0mn0-crispy-doom-5.3/share/doc/crispy-doom/../crispy-doom'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 COPYING.md README.md README.Music.md NEWS.md PHILOSOPHY.md ChangeLog NOT-BUGS.md '/nix/store/6vpg2pmpccivgwvpm7398lwk33na0mn0-crispy-doom-5.3/share/doc/crispy-doom/../crispy-doom'
make[2]: Leaving directory '/private/tmp/nix-build-crispy-doom-5.3.drv-0/crispy-doom-crispy-doom-5.3'
make[1]: Leaving directory '/private/tmp/nix-build-crispy-doom-5.3.drv-0/crispy-doom-crispy-doom-5.3'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vpg2pmpccivgwvpm7398lwk33na0mn0-crispy-doom-5.3/bin
patching script interpreter paths in /nix/store/6vpg2pmpccivgwvpm7398lwk33na0mn0-crispy-doom-5.3
/nix/store/6vpg2pmpccivgwvpm7398lwk33na0mn0-crispy-doom-5.3
```
