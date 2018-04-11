From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cytoscape: 3.6.0 -> 3.6.1
Date: Wed, 11 Apr 2018 08:44:11 +0000
Message-ID: <38740.c380375427@nixpkgs.nixlore.dev>
In-Reply-To: <38740@nixpkgs.nixlore.dev>
References: <38740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38740#issuecomment-380375427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38740&attempt_id=709d4094-f68b-4771-a6c5-9de8bb3852e2)

Attempted: cytoscape

Partial log (click to expand)
```
'sampleData/galFiltered.sif' -> '/nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1/share/sampleData/galFiltered.sif'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1/bin
patching script interpreter paths in /nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1
/nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1/share/.cytoscape.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1/share/framework/bin/karaf: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1/share/gen_vmoptions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-cytoscape-3.6.1.drv-0 in /nix/store/87clhargb10b1aps6nq86k0xz6yqyydz-cytoscape-3.6.1...
```
