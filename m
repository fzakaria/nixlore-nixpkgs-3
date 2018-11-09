From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018.09.04 -> 2018.10.27
Date: Fri, 09 Nov 2018 23:42:36 +0000
Message-ID: <50086.c437529864@nixpkgs.nixlore.dev>
In-Reply-To: <50086@nixpkgs.nixlore.dev>
References: <50086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50086#issuecomment-437529864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50086&attempt_id=766618a7-09f0-48cb-bd4e-6eeb767d4336)

Attempted: kakoune

Partial log (click to expand)
```
[ -e /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/kak/autoload ] || ln -s rc /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/kak/autoload
install -m 0644 ../colors/* /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/kak/colors
install -m 0644 ../README.asciidoc /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/doc/kak
install -m 0644 ../doc/kak.1.gz /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27/bin
patching script interpreter paths in /nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27
/nix/store/mfr82p5jcsmk412id6a3mvnd4mgk0y2r-kakoune-unstable-2018.10.27
```
