From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumstick: 1.1.0 -> 1.1.1
Date: Thu, 08 Mar 2018 15:13:47 +0000
Message-ID: <36511.c371516624@nixpkgs.nixlore.dev>
In-Reply-To: <36511@nixpkgs.nixlore.dev>
References: <36511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36511#issuecomment-371516624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36511&attempt_id=9a33bcb8-b8f0-4507-adb1-654fc3212fba)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c0gfzbajq5x19gcqysb4nk9h0ak9c1ra-drumstick-1.1.1-dev
checking for references to /build in /nix/store/c0gfzbajq5x19gcqysb4nk9h0ak9c1ra-drumstick-1.1.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/prw3p33avx5iq5dyvya8zg546m94d9wy-drumstick-1.1.1-man
gzipping man pages under /nix/store/prw3p33avx5iq5dyvya8zg546m94d9wy-drumstick-1.1.1-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/prw3p33avx5iq5dyvya8zg546m94d9wy-drumstick-1.1.1-man
checking for references to /build in /nix/store/prw3p33avx5iq5dyvya8zg546m94d9wy-drumstick-1.1.1-man...
postPatchMkspecs
/nix/store/pffls3axf4lsxg5m4s5fsv5chxld7nil-drumstick-1.1.1
```
