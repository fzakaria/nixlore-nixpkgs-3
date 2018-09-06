From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pymatgen: 2018.8.10 -> 2018.9.1
Date: Thu, 06 Sep 2018 07:26:34 +0000
Message-ID: <46132.c418992939@nixpkgs.nixlore.dev>
In-Reply-To: <46132@nixpkgs.nixlore.dev>
References: <46132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46132#issuecomment-418992939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46132&attempt_id=69e4cf36-bd97-400f-8e45-e978ee233c79)

Attempted: pythonPackages.pymatgen

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/lib  /nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin
patching script interpreter paths in /nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1
checking for references to /build in /nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/feff_plot_dos'...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/feff_input_generation'...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/feff_plot_cross_section'...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/pmg'...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/get_environment'...
wrapping `/nix/store/4ws66nq18ggiil5pbfqgnqxv0244hijk-python2.7-pymatgen-2018.9.1/bin/gaussian_analyzer'...
```
