From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix build by adding mesa_noglu for dri package
Date: Sun, 13 May 2018 13:51:07 +0000
Message-ID: <40438.c388628298@nixpkgs.nixlore.dev>
In-Reply-To: <40438@nixpkgs.nixlore.dev>
References: <40438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40438#issuecomment-388628298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40438&attempt_id=4ccd6d91-2b09-4737-a0a8-2c14d0eae328)

Attempted: xorg.xorgserver

Partial log (click to expand)
```
gzipping man pages under /nix/store/vmx2skp6jq3yqqcpa0irrx878f1xnygp-xorg-server-1.19.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmx2skp6jq3yqqcpa0irrx878f1xnygp-xorg-server-1.19.6/lib  /nix/store/vmx2skp6jq3yqqcpa0irrx878f1xnygp-xorg-server-1.19.6/bin
patching script interpreter paths in /nix/store/vmx2skp6jq3yqqcpa0irrx878f1xnygp-xorg-server-1.19.6
checking for references to /build in /nix/store/vmx2skp6jq3yqqcpa0irrx878f1xnygp-xorg-server-1.19.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/4y2097q602kav0vj7mzsk93kjl7zvvf0-xorg-server-1.19.6-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4y2097q602kav0vj7mzsk93kjl7zvvf0-xorg-server-1.19.6-dev/lib
patching script interpreter paths in /nix/store/4y2097q602kav0vj7mzsk93kjl7zvvf0-xorg-server-1.19.6-dev
checking for references to /build in /nix/store/4y2097q602kav0vj7mzsk93kjl7zvvf0-xorg-server-1.19.6-dev...
```
