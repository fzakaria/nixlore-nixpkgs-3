From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.54 -> 0.1.56
Date: Fri, 17 Aug 2018 14:19:39 +0000
Message-ID: <45265.c413881013@nixpkgs.nixlore.dev>
In-Reply-To: <45265@nixpkgs.nixlore.dev>
References: <45265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45265#issuecomment-413881013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45265&attempt_id=fbcb9de4-562c-45a7-bc63-cd90778254d1)

Attempted: gegl_0_4

Partial log (click to expand)
```
shrinking /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/lib/libgegl-npd-0.4.so
shrinking /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/lib/libgegl-0.4.so.0.406.0
shrinking /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/bin/gegl
shrinking /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/bin/gegl-imgcmp
shrinking /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/bin/gcut
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/lib  /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6/bin
patching script interpreter paths in /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6
checking for references to /build in /nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6...
/nix/store/7sa85i9kr5vnnhfcn0w03ymyxslxsqpw-gegl-0.4.6
```
