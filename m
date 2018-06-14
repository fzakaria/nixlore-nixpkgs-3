From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 21:48:23 +0000
Message-ID: <42046.c397448960@nixpkgs.nixlore.dev>
In-Reply-To: <42046@nixpkgs.nixlore.dev>
References: <42046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42046#issuecomment-397448960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42046&attempt_id=d2ad6f42-22ed-434b-8dd3-0bce8d863d9f)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6skdis09nz5038shnkiwf6rs0vb5flbm-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/6skdis09nz5038shnkiwf6rs0vb5flbm-libgcrypt-1.8.3-dev
/nix/store/6skdis09nz5038shnkiwf6rs0vb5flbm-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/6skdis09nz5038shnkiwf6rs0vb5flbm-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hd9jihqdy5m7g5w0bl7yywpgs4jqqw6d-libgcrypt-1.8.3-info
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hd9jihqdy5m7g5w0bl7yywpgs4jqqw6d-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/hd9jihqdy5m7g5w0bl7yywpgs4jqqw6d-libgcrypt-1.8.3-info...
/nix/store/llkqragsii47x4c9mc1mgbsiwc3d0qxs-libgcrypt-1.8.3
```
