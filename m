From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 18:58:27 +0000
Message-ID: <37589.c375420867@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375420867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=b9cf11ec-ca56-4a32-9ff1-93b4ee0cfbf7)

Attempted: lilypond, guile_1_8

Partial log (click to expand)
```
/nix/store/f0wfisyv8mp8d690nhlsk7q8cfhy8xjy-guile-1.8.8/share/guile/1.8/scripts/scan-api: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/f0wfisyv8mp8d690nhlsk7q8cfhy8xjy-guile-1.8.8/share/guile/1.8/scripts/display-commentary: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/f0wfisyv8mp8d690nhlsk7q8cfhy8xjy-guile-1.8.8/share/guile/1.8/scripts/snarf-check-and-output-texi: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wiag42zalz45q6cn68khhl1hkxlrsmp-guile-1.8.8-dev/lib
patching script interpreter paths in /nix/store/8wiag42zalz45q6cn68khhl1hkxlrsmp-guile-1.8.8-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mxnnqh010l40b07l661g26vg6cvnidki-guile-1.8.8-info
cannot build derivation '/nix/store/q5a51nwwp80iszalxkprhm7mlr6ln5d9-lilypond-2.18.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q5a51nwwp80iszalxkprhm7mlr6ln5d9-lilypond-2.18.2.drv' failed
```
