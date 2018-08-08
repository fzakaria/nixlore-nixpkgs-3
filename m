From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.16 -> 1.2.17
Date: Wed, 08 Aug 2018 20:33:05 +0000
Message-ID: <44753.c411542716@nixpkgs.nixlore.dev>
In-Reply-To: <44753@nixpkgs.nixlore.dev>
References: <44753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44753#issuecomment-411542716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44753&attempt_id=71ed2c9d-eccf-4147-b30f-4d1b841c2dd7)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.17'
make[1]: Leaving directory '/build/librelp-1.2.17'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17
shrinking /nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17/lib/librelp.so.0.4.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17/lib
patching script interpreter paths in /nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17
checking for references to /build in /nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17...
/nix/store/q01xcb8nj1rc7fpckgl2kjb5iplx46z7-librelp-1.2.17
```
