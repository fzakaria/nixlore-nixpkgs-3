From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: get rid of compiler from the runtime closure
Date: Tue, 06 Nov 2018 19:42:17 +0000
Message-ID: <49812.c436382883@nixpkgs.nixlore.dev>
In-Reply-To: <49812@nixpkgs.nixlore.dev>
References: <49812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49812#issuecomment-436382883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49812&attempt_id=af19a8c9-5d21-409e-9402-414a3e1545ef)

Attempted: gimp

Partial log (click to expand)
```
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-to-gradient/palette-to-gradient.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-sort/palette-sort.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-offset/palette-offset.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/histogram-export/histogram-export.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/gradients-save-as-css/gradients-save-as-css.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/foggify/foggify.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/file-openraster/file-openraster.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/colorxhtml/colorxhtml.py'...
wrapping `/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6/lib/gimp/2.0/plug-ins/python-console/python-console.py'...
/nix/store/n3j6nxmqq0ikpr5avv85bgn3aqganb6x-gimp-2.10.6
```
