From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: get rid of compiler from the runtime closure
Date: Tue, 06 Nov 2018 19:55:08 +0000
Message-ID: <49812.c436386977@nixpkgs.nixlore.dev>
In-Reply-To: <49812@nixpkgs.nixlore.dev>
References: <49812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49812#issuecomment-436386977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49812&attempt_id=70952c28-c701-475c-ade2-77cadafeff37)

Attempted: gimp

Partial log (click to expand)
```
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-sort/palette-sort.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-to-gradient/palette-to-gradient.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/colorxhtml/colorxhtml.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/py-slice/py-slice.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/python-console/python-console.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/file-openraster/file-openraster.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/python-eval/python-eval.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/foggify/foggify.py'...
wrapping `/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6/lib/gimp/2.0/plug-ins/gradients-save-as-css/gradients-save-as-css.py'...
/nix/store/jlphd3jbz1bzb1s3im1f3q728fbm1ik1-gimp-2.10.6
```
