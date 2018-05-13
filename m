From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix build by adding mesa_noglu for dri package
Date: Sun, 13 May 2018 13:59:27 +0000
Message-ID: <40438.c388628878@nixpkgs.nixlore.dev>
In-Reply-To: <40438@nixpkgs.nixlore.dev>
References: <40438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40438#issuecomment-388628878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40438&attempt_id=932f56e1-58a9-43d2-a244-10ad3a020892)

Attempted: xorg.xorgserver

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whn34q7xhw22qcsgp26xgqvy956dpwv7-xorg-server-1.19.6/lib  /nix/store/whn34q7xhw22qcsgp26xgqvy956dpwv7-xorg-server-1.19.6/bin
patching script interpreter paths in /nix/store/whn34q7xhw22qcsgp26xgqvy956dpwv7-xorg-server-1.19.6
checking for references to /build in /nix/store/whn34q7xhw22qcsgp26xgqvy956dpwv7-xorg-server-1.19.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/36dspjrw8ahngdwhh3z7kcklnc79c66r-xorg-server-1.19.6-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/36dspjrw8ahngdwhh3z7kcklnc79c66r-xorg-server-1.19.6-dev/lib
patching script interpreter paths in /nix/store/36dspjrw8ahngdwhh3z7kcklnc79c66r-xorg-server-1.19.6-dev
checking for references to /build in /nix/store/36dspjrw8ahngdwhh3z7kcklnc79c66r-xorg-server-1.19.6-dev...
/nix/store/whn34q7xhw22qcsgp26xgqvy956dpwv7-xorg-server-1.19.6
```
