From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus: 0.130 -> 0.133
Date: Mon, 19 Nov 2018 18:10:30 +0000
Message-ID: <50759.c439988793@nixpkgs.nixlore.dev>
In-Reply-To: <50759@nixpkgs.nixlore.dev>
References: <50759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50759#issuecomment-439988793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50759&attempt_id=d3b27233-5f25-441d-81f8-f080a4e28f58)

Attempted: culmus

Partial log (click to expand)
```
'ShofarRegular.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/ShofarRegular.ttf'
'ShofarRegularOblique.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/ShofarRegularOblique.ttf'
'SimpleCLM-Bold.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/SimpleCLM-Bold.ttf'
'SimpleCLM-BoldOblique.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/SimpleCLM-BoldOblique.ttf'
'SimpleCLM-Medium.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/SimpleCLM-Medium.ttf'
'SimpleCLM-MediumOblique.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/SimpleCLM-MediumOblique.ttf'
'StamAshkenazCLM.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/StamAshkenazCLM.ttf'
'StamSefaradCLM.ttf' -> '/nix/store/fha4layy8nbf914lig1j4mmpblk1kswz-culmus-0.133/share/fonts/truetype/StamSefaradCLM.ttf'
fixed-output derivation produced path '/nix/store/vmjy229y1s09vp9b9kccv0cc5xlm7vl4-culmus-0.133' with sha256 hash '1jxg2wf4kwasp5cia00nki2lrcdnhsyh4yy7d05l0a9bim5hq2lr' instead of the expected hash '0q80j3vixn364sc23hcy6098rkgy0kb4p91lky6224am1dwn2qmr'
error: build of '/nix/store/nbkjbla9x9n0r1wiq2ys072cchkdx9ya-culmus-0.133.drv' failed
```
