From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ht: fix gcc7 compilation
Date: Sat, 10 Mar 2018 15:58:52 +0000
Message-ID: <36753.c372040468@nixpkgs.nixlore.dev>
In-Reply-To: <36753@nixpkgs.nixlore.dev>
References: <36753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36753#issuecomment-372040468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36753&attempt_id=aca2406e-4a89-4152-b845-906c27968874)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ht-2.1.0'
make[1]: Leaving directory '/build/ht-2.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0
shrinking /nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0/bin/ht
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0/bin
patching script interpreter paths in /nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0
checking for references to /build in /nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0...
/nix/store/vcns3kp5jn2q9vyh5nphbaydnwc0m425-ht-2.1.0
```
