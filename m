From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csv: 2.0 -> 2.1
Date: Wed, 08 Aug 2018 22:43:06 +0000
Message-ID: <44735.c411576941@nixpkgs.nixlore.dev>
In-Reply-To: <44735@nixpkgs.nixlore.dev>
References: <44735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44735#issuecomment-411576941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44735&attempt_id=be927049-823c-4410-8930-eea6f8b9f6dc)

Attempted: ocamlPackages.csv, virt-top

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virt-top-18a751d/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable
shrinking /nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable/bin/virt-top
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable/bin
patching script interpreter paths in /nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable
checking for references to /build in /nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable...
/nix/store/4lgv4hjf2rvl78gy7rvy0qwnyhry22cm-ocaml4.06.1-csv-2.1
/nix/store/ka9h79riv7za97k46k539jr8dy87w86z-virt-top-2017-11-18-unstable
```
