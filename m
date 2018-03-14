From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 10.0.3 -> 10.0.4
Date: Wed, 14 Mar 2018 18:29:14 +0000
Message-ID: <37001.c373128185@nixpkgs.nixlore.dev>
In-Reply-To: <37001@nixpkgs.nixlore.dev>
References: <37001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37001#issuecomment-373128185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37001&attempt_id=06022d27-a221-40a8-b90b-a35e1efd1a29)

Attempted: gucharmap

Partial log (click to expand)
```
Wrapping program /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/bin/charmap
Wrapping program /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/bin/gucharmap
shrinking RPATHs of ELF executables and libraries in /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4
shrinking /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/bin/.gucharmap-wrapped
shrinking /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/lib/libgucharmap_2_90.so.7.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/lib  /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4/bin
patching script interpreter paths in /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4
checking for references to /build in /nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4...
/nix/store/9vg6m90pzwmkzawmf77mjkj8h3c23l19-gucharmap-10.0.4
```
