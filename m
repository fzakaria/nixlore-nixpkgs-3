From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus_font_ttf: 4.40.1 -> 4.46.0
Date: Sun, 18 Nov 2018 19:17:05 +0000
Message-ID: <50616.c439717806@nixpkgs.nixlore.dev>
In-Reply-To: <50616@nixpkgs.nixlore.dev>
References: <50616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50616#issuecomment-439717806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50616&attempt_id=c1d64608-9ba9-423a-a6bb-984085798d84)

Attempted: terminus_font_ttf

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
100  513k  100  513k    0     0   788k      0 --:--:-- --:--:-- --:--:--  787k
Archive:  /build/file
  inflating: TerminusTTF-4.46.0.ttf
  inflating: TerminusTTF-Bold-4.46.0.ttf
  inflating: TerminusTTF-Italic-4.46.0.ttf
  inflating: TerminusTTF-Bold Italic-4.46.0.ttf
  inflating: COPYING
fixed-output derivation produced path '/nix/store/rvmvl3g1wq8nvckhwh0j8zqra5k7jxik-terminus-font-ttf-4.46.0' with sha256 hash '129rfmwnm2bhp99w4zl262l6sdx8pddc0gf1ispjqs6dz3m3mdkp' instead of the expected hash '1pggf66j5fhdf4fzln2vbidql0pqr60l5axww1q4m3xliywwgmq2'
error: build of '/nix/store/wz3nid5pxbll0znqb8yxwqldchyvrg5k-terminus-font-ttf-4.46.0.drv' failed
```
