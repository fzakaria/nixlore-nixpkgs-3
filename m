From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tudu: 0.10 -> 0.10.2
Date: Wed, 28 Feb 2018 17:58:20 +0000
Message-ID: <36070.c369326198@nixpkgs.nixlore.dev>
In-Reply-To: <36070@nixpkgs.nixlore.dev>
References: <36070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36070#issuecomment-369326198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36070&attempt_id=182fbc9f-4f72-4bfc-8679-187707afd11f)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/tudu-0.10.2/data'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2
shrinking /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2/bin/tudu
gzipping man pages under /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2/bin
patching script interpreter paths in /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2
checking for references to /build in /nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2...
/nix/store/sivypwy13fp1flcpqj7yilq4x9j9472s-tudu-0.10.2
```
