From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 13:38:18 +0000
Message-ID: <48337.c430240609@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-430240609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=e62ad896-2fd8-41b3-a496-34f31a6e5c84)

Attempted: nginx

Partial log (click to expand)
```
test -d '/nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0/logs' \
        || mkdir -p '/nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0/logs'
make[1]: Leaving directory '/build/nginx-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0
shrinking /nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0/bin/nginx
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0
checking for references to /build in /nix/store/d1mpq32i9qyvpiw1x4qq3dj2k3w6r0w6-nginx-1.14.0...
```
