From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_original: fix hash
Date: Fri, 20 Apr 2018 04:30:33 +0000
Message-ID: <39181.c382972197@nixpkgs.nixlore.dev>
In-Reply-To: <39181@nixpkgs.nixlore.dev>
References: <39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39181#issuecomment-382972197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39181&attempt_id=b98c95d2-4c46-4701-9230-5e79bcecd5f7)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzqrlyyj5y78kphj187fs4dydpznpiq7-libjpeg-9c/lib
patching script interpreter paths in /nix/store/pzqrlyyj5y78kphj187fs4dydpznpiq7-libjpeg-9c
checking for references to /build in /nix/store/pzqrlyyj5y78kphj187fs4dydpznpiq7-libjpeg-9c...
shrinking RPATHs of ELF executables and libraries in /nix/store/dhnzcz1bxc4x8xfbkvj906z8cjh71mm3-libjpeg-9c-man
gzipping man pages under /nix/store/dhnzcz1bxc4x8xfbkvj906z8cjh71mm3-libjpeg-9c-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dhnzcz1bxc4x8xfbkvj906z8cjh71mm3-libjpeg-9c-man
checking for references to /build in /nix/store/dhnzcz1bxc4x8xfbkvj906z8cjh71mm3-libjpeg-9c-man...
/nix/store/f004ngdf9vn22lagn4jw7dapbzqxdksv-libjpeg-9c-bin
```
