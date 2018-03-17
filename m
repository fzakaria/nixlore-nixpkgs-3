From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 17.11 -> 18.03
Date: Sat, 17 Mar 2018 08:04:18 +0000
Message-ID: <37229.c373902552@nixpkgs.nixlore.dev>
In-Reply-To: <37229@nixpkgs.nixlore.dev>
References: <37229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37229#issuecomment-373902552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37229&attempt_id=97b427c8-bb9b-42c8-8d57-f1e30511d56a)

Attempted: mpc-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03
shrinking /nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03/bin/mpc-qt
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03/bin
patching script interpreter paths in /nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03
checking for references to /build in /nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03...
postPatchMkspecs
postPatchMkspecs
/nix/store/mxf4pmb3fikn1hyh2l7yj66bi3fxm586-mpc-qt-18.03
```
