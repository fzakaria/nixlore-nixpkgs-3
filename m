From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.6 -> 2.0.9
Date: Fri, 17 Aug 2018 02:30:48 +0000
Message-ID: <45167.c413739768@nixpkgs.nixlore.dev>
In-Reply-To: <45167@nixpkgs.nixlore.dev>
References: <45167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45167#issuecomment-413739768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45167&attempt_id=0663010b-d89d-46b2-9142-5f1b94eb7cbf)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.9'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9
shrinking /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9/lib/pgroonga.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9/lib  /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9/bin
patching script interpreter paths in /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9
checking for references to /build in /nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9...
/nix/store/z6lqci872qmdkyg29ldrwa642kwvlrik-pgroonga-2.0.9
```
