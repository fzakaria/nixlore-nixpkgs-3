From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 18:59:00 +0000
Message-ID: <37589.c375058861@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375058861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=66fa812d-3365-4ec3-91ed-6ac44288172d)

Attempted: lilypond

Partial log (click to expand)
```
/nix/store/nasip03m2rw73w0sjl5ylmlhrfphafcw-guile-1.8.8/share/guile/1.8/scripts/scan-api: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/nasip03m2rw73w0sjl5ylmlhrfphafcw-guile-1.8.8/share/guile/1.8/scripts/display-commentary: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/nasip03m2rw73w0sjl5ylmlhrfphafcw-guile-1.8.8/share/guile/1.8/scripts/snarf-check-and-output-texi: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4yk8cy43fzjj55b6p73rqfyywb7zm45-guile-1.8.8-dev/lib
patching script interpreter paths in /nix/store/j4yk8cy43fzjj55b6p73rqfyywb7zm45-guile-1.8.8-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5qkv2dkrab19pvpw3mh0fn2r5cm31xqm-guile-1.8.8-info
cannot build derivation '/nix/store/0x5ja8l5zdfi0jwjs7gsx5hshnwdv9gs-lilypond-2.18.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0x5ja8l5zdfi0jwjs7gsx5hshnwdv9gs-lilypond-2.18.2.drv' failed
```
