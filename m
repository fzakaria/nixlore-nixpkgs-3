From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pymc3: init at 3.2
Date: Sat, 28 Apr 2018 21:22:31 +0000
Message-ID: <39662.c385206338@nixpkgs.nixlore.dev>
In-Reply-To: <39662@nixpkgs.nixlore.dev>
References: <39662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39662#issuecomment-385206338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39662&attempt_id=f957f0bf-0e87-476c-8318-b90a84684538)

Attempted: python2.pkgs.patsy, python3.pkgs.patsy, python3.pkgs.pymc3

Partial log (click to expand)
```
/build/pymc3-3.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdgw0bn12mvfmpc3fdqfdsib2w6bbr7h-python3.6-pymc3-3.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdgw0bn12mvfmpc3fdqfdsib2w6bbr7h-python3.6-pymc3-3.2/lib
patching script interpreter paths in /nix/store/pdgw0bn12mvfmpc3fdqfdsib2w6bbr7h-python3.6-pymc3-3.2
checking for references to /build in /nix/store/pdgw0bn12mvfmpc3fdqfdsib2w6bbr7h-python3.6-pymc3-3.2...
/nix/store/xgc62i0mwcdgijn1vm1mq1rq0dbm2adn-python2.7-patsy-0.5.0
/nix/store/zc5cv4z63naa0akwg0dpc07r5bdxhm5k-python3.6-patsy-0.5.0
/nix/store/pdgw0bn12mvfmpc3fdqfdsib2w6bbr7h-python3.6-pymc3-3.2
```
