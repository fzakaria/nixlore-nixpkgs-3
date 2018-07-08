From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsyncthingtray: fix compile with Qt 5.11
Date: Sun, 08 Jul 2018 00:26:33 +0000
Message-ID: <43158.c403251978@nixpkgs.nixlore.dev>
In-Reply-To: <43158@nixpkgs.nixlore.dev>
References: <43158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43158#issuecomment-403251978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43158&attempt_id=0aafe71a-0f40-4fae-99ed-f55dfda31393)

Attempted: qsyncthingtray

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8
shrinking /nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8/bin/qsyncthingtray
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8/bin
patching script interpreter paths in /nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8
checking for references to /build in /nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8...
postPatchMkspecs
postPatchMkspecs
/nix/store/5wbvwjd66xf8v1ds4dichjsh9lxl7vxj-qsyncthingtray-0.5.8
```
