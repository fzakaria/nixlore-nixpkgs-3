From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12.1 -> 4.13
Date: Thu, 04 Oct 2018 18:49:00 +0000
Message-ID: <47826.c427129283@nixpkgs.nixlore.dev>
In-Reply-To: <47826@nixpkgs.nixlore.dev>
References: <47826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47826#issuecomment-427129283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47826&attempt_id=9aec55a6-76f1-4926-9e8d-7069bf9bfcfb)

Attempted: openscad

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git
shrinking /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git/bin/openscad
gzipping man pages under /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git/bin
patching script interpreter paths in /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git
checking for references to /build in /nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git...
postPatchMkspecs
/nix/store/xsy3bq9p3ss17rrybby48kgzhm7vingl-openscad-2018.04-git
```
