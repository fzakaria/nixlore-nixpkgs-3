From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.4.6 -> 3.5.0
Date: Sat, 09 Jun 2018 22:11:33 +0000
Message-ID: <41746.c396002293@nixpkgs.nixlore.dev>
In-Reply-To: <41746@nixpkgs.nixlore.dev>
References: <41746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41746#issuecomment-396002293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41746&attempt_id=e33f961f-7f96-4293-87ba-667805518a40)

Attempted: antibody

Partial log (click to expand)
```
/private/tmp/nix-build-antibody-3.5.0.drv-0/go /private/tmp/nix-build-antibody-3.5.0.drv-0
/private/tmp/nix-build-antibody-3.5.0.drv-0
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhfxwdjjpqbdqzb4n9bjvfpa5sgggb9n-antibody-3.5.0-bin/bin
patching script interpreter paths in /nix/store/hhfxwdjjpqbdqzb4n9bjvfpa5sgggb9n-antibody-3.5.0-bin
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7r2sf7r71p2cc6dimki0ydwg70wbb2lp-antibody-3.5.0
/nix/store/7r2sf7r71p2cc6dimki0ydwg70wbb2lp-antibody-3.5.0/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/hhfxwdjjpqbdqzb4n9bjvfpa5sgggb9n-antibody-3.5.0-bin
```
