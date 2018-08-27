From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 14:29:11 +0000
Message-ID: <45432.c416245724@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416245724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=0dc132af-8c30-4fb0-8653-287f00d93e7c)

Attempted: texlive.bin.core-big

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3jcgl4sap9n5acarcsdwjxnw1km9v78c-texlive-core-big.bin-2018-luatex/bin
patching script interpreter paths in /nix/store/3jcgl4sap9n5acarcsdwjxnw1km9v78c-texlive-core-big.bin-2018-luatex
checking for references to /build in /nix/store/3jcgl4sap9n5acarcsdwjxnw1km9v78c-texlive-core-big.bin-2018-luatex...
shrinking RPATHs of ELF executables and libraries in /nix/store/001035n1lp7iymyxr2gdmkj1dwz0q2js-texlive-core-big.bin-2018-xetex
shrinking /nix/store/001035n1lp7iymyxr2gdmkj1dwz0q2js-texlive-core-big.bin-2018-xetex/bin/xetex
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/001035n1lp7iymyxr2gdmkj1dwz0q2js-texlive-core-big.bin-2018-xetex/bin
patching script interpreter paths in /nix/store/001035n1lp7iymyxr2gdmkj1dwz0q2js-texlive-core-big.bin-2018-xetex
checking for references to /build in /nix/store/001035n1lp7iymyxr2gdmkj1dwz0q2js-texlive-core-big.bin-2018-xetex...
/nix/store/5x0fhgqizkmx0gyjmzwskc7p72i9f7r1-texlive-core-big.bin-2018
```
