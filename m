From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis: init 2018.08.01
Date: Thu, 02 Aug 2018 07:57:57 +0000
Message-ID: <44328.c409840515@nixpkgs.nixlore.dev>
In-Reply-To: <44328@nixpkgs.nixlore.dev>
References: <44328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44328#issuecomment-409840515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44328&attempt_id=2afb5c49-bfcf-4895-8c24-89718d967066)

Attempted: trellis

Partial log (click to expand)
```
-- Installing: /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/share/trellis/database/.gitignore
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01
shrinking /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/bin/ecpunpack
shrinking /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/bin/ecppack
shrinking /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/lib/libtrellis.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/lib  /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01/bin
patching script interpreter paths in /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01
checking for references to /build in /nix/store/d18l2zywkqix21ncn5q5fwg68mg0yrsr-trellis-2018.08.01...
```
