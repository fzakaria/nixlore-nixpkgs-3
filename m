From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 11:18:56 +0000
Message-ID: <51179.c442798002@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-442798002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51179&attempt_id=16b190e1-0687-4981-b01a-a4c9447de390)

Attempted: python27Packages.boltons, python27Packages.face, python27Packages.glom, python37Packages.boltons, python37Packages.face, python37Packages.glom

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1/lib  /nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1/bin
patching script interpreter paths in /nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1
checking for references to /build in /nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1...
wrapping `/nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1/bin/glom'...
/nix/store/p7bsk9cmn4byprmf8gf3rl190b89h0y2-python2.7-boltons-18.0.1
/nix/store/jy17wagvjdhhw72wssx4ky2a3xdx0jzc-python2.7-face-0.1.0
/nix/store/xsq82h3gwix600f6n9majb8img65ab5v-python2.7-glom-18.3.1
/nix/store/drv07map13dys0qqa3iq3wjz2mfldwza-python3.7-boltons-18.0.1
/nix/store/i5zfjj2j0fg8h9bd799v37mmzsy679kn-python3.7-face-0.1.0
/nix/store/zcjn8ncdizaxid60kg570xq5cr99dh9v-python3.7-glom-18.3.1
```
