From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.43.8 -> 1.44.1
Date: Wed, 28 Mar 2018 11:48:23 +0000
Message-ID: <37988.c376858326@nixpkgs.nixlore.dev>
In-Reply-To: <37988@nixpkgs.nixlore.dev>
References: <37988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37988#issuecomment-376858326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37988&attempt_id=b0de501f-90b9-4dd4-a3e4-9f92f7f8a854)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b9f4gid4ks6kfnlh9d1lknx8c948rds7-e2fsprogs-1.44.1-man
gzipping man pages under /nix/store/b9f4gid4ks6kfnlh9d1lknx8c948rds7-e2fsprogs-1.44.1-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b9f4gid4ks6kfnlh9d1lknx8c948rds7-e2fsprogs-1.44.1-man
checking for references to /build in /nix/store/b9f4gid4ks6kfnlh9d1lknx8c948rds7-e2fsprogs-1.44.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/qvcjzawhkf3ph71lglk09b4157pgswl2-e2fsprogs-1.44.1-info
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qvcjzawhkf3ph71lglk09b4157pgswl2-e2fsprogs-1.44.1-info
checking for references to /build in /nix/store/qvcjzawhkf3ph71lglk09b4157pgswl2-e2fsprogs-1.44.1-info...
/nix/store/ky8rc5w5vyb0rm72iqp6rfj2gdzadgg3-e2fsprogs-1.44.1-bin
```
