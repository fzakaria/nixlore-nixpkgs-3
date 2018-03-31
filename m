From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: 0.32.2 -> 0.32.3
Date: Sat, 31 Mar 2018 15:40:01 +0000
Message-ID: <38234.c377701821@nixpkgs.nixlore.dev>
In-Reply-To: <38234@nixpkgs.nixlore.dev>
References: <38234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38234#issuecomment-377701821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38234&attempt_id=6a4d29eb-16b1-41d1-a404-8de4db7ef131)

Attempted: icoutils

Partial log (click to expand)
```
shrinking /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/bin/wrestool
shrinking /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/bin/icotool
gzipping man pages under /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/bin
patching script interpreter paths in /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3
/nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/bin/.genresscript-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3/bin/.extresso-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3...
/nix/store/3bcq27d2k1ikzxy5bxdfyk84gjhp7mwm-icoutils-0.32.3
```
