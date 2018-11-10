From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gimp:_2.10.6_=E2=86=92_2.10.8?=
Date: Sat, 10 Nov 2018 04:14:27 +0000
Message-ID: <50116.c437556809@nixpkgs.nixlore.dev>
In-Reply-To: <50116@nixpkgs.nixlore.dev>
References: <50116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50116#issuecomment-437556809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50116&attempt_id=d3f4fe5f-eb3a-4df6-960b-59e2ca4b8a4c)

Attempted: gegl_0_4

Partial log (click to expand)
```
shrinking /nix/store/2rk9k0n5k6b3y0nni4hyf19zxi6p51qk-gegl-0.4.12-dev/bin/gegl
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rk9k0n5k6b3y0nni4hyf19zxi6p51qk-gegl-0.4.12-dev/lib  /nix/store/2rk9k0n5k6b3y0nni4hyf19zxi6p51qk-gegl-0.4.12-dev/bin
patching script interpreter paths in /nix/store/2rk9k0n5k6b3y0nni4hyf19zxi6p51qk-gegl-0.4.12-dev
checking for references to /build in /nix/store/2rk9k0n5k6b3y0nni4hyf19zxi6p51qk-gegl-0.4.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xrb74szr21n5xvqvxmfsx1pwywpgn7kv-gegl-0.4.12-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xrb74szr21n5xvqvxmfsx1pwywpgn7kv-gegl-0.4.12-devdoc
checking for references to /build in /nix/store/xrb74szr21n5xvqvxmfsx1pwywpgn7kv-gegl-0.4.12-devdoc...
/nix/store/0bav10yifj2n3ym5y6rd45772mqdypz6-gegl-0.4.12
```
