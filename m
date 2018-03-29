From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] staging-18.03 merge
Date: Thu, 29 Mar 2018 17:12:03 +0000
Message-ID: <38054.c377306084@nixpkgs.nixlore.dev>
In-Reply-To: <38054@nixpkgs.nixlore.dev>
References: <38054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38054#issuecomment-377306084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38054&attempt_id=0e882235-6dbb-4747-a9c0-50f16cc15597)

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
