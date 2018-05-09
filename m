From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 17.3.9 -> 18.0.3
Date: Wed, 09 May 2018 06:25:04 +0000
Message-ID: <40179.c387633338@nixpkgs.nixlore.dev>
In-Reply-To: <40179@nixpkgs.nixlore.dev>
References: <40179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40179#issuecomment-387633338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40179&attempt_id=e52d3dc7-463e-43e8-9e26-bfcbfd04386c)

Attempted: mesa_noglu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/m28am4wisgqnb5fpsfnzyfjxxag6i33d-mesa-noglu-18.0.3-drivers/lib
patching script interpreter paths in /nix/store/m28am4wisgqnb5fpsfnzyfjxxag6i33d-mesa-noglu-18.0.3-drivers
checking for references to /build in /nix/store/m28am4wisgqnb5fpsfnzyfjxxag6i33d-mesa-noglu-18.0.3-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/l5pwl2hdcg99krwh1wzcmvf4xdpizby1-mesa-noglu-18.0.3-osmesa
shrinking /nix/store/l5pwl2hdcg99krwh1wzcmvf4xdpizby1-mesa-noglu-18.0.3-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/q2aqbrb18bhmisv5kcgbddikf63ywhqg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5pwl2hdcg99krwh1wzcmvf4xdpizby1-mesa-noglu-18.0.3-osmesa/lib
patching script interpreter paths in /nix/store/l5pwl2hdcg99krwh1wzcmvf4xdpizby1-mesa-noglu-18.0.3-osmesa
checking for references to /build in /nix/store/l5pwl2hdcg99krwh1wzcmvf4xdpizby1-mesa-noglu-18.0.3-osmesa...
/nix/store/l4fpgwzi3dwps84ixi0l9ycmcwcw97xq-mesa-noglu-18.0.3
```
