From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 23:06:30 +0000
Message-ID: <36323.c370600140@nixpkgs.nixlore.dev>
In-Reply-To: <36323@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#issuecomment-370600140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36323&attempt_id=d0612610-349b-4214-be63-c3469c86687a)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zvmljpgdkp19v993fwgn5wcvqm5k40xy-python2.7-Pillow-5.0.0/lib
patching script interpreter paths in /nix/store/zvmljpgdkp19v993fwgn5wcvqm5k40xy-python2.7-Pillow-5.0.0
Processing ./Pillow-5.0.0-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: Pillow
Successfully installed Pillow-5.0.0
/private/tmp/nix-build-python3.6-Pillow-5.0.0.drv-0/Pillow-5.0.0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/apkg3k5mhgn21cb8ds7658ymbdhlchgl-python3.6-Pillow-5.0.0/lib
patching script interpreter paths in /nix/store/apkg3k5mhgn21cb8ds7658ymbdhlchgl-python3.6-Pillow-5.0.0
```
