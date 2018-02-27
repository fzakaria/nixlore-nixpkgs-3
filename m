From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvbpsi: 0.2.2 -> 1.3.2
Date: Tue, 27 Feb 2018 05:26:44 +0000
Message-ID: <35760.c368751960@nixpkgs.nixlore.dev>
In-Reply-To: <35760@nixpkgs.nixlore.dev>
References: <35760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35760#issuecomment-368751960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35760&attempt_id=68863a23-6fbe-4109-9e62-6527500a6d6f)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libdvbpsi-1.3.2'
make[1]: Leaving directory '/build/libdvbpsi-1.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2
shrinking /nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2/lib/libdvbpsi.so.10.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2/lib
patching script interpreter paths in /nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2
checking for references to /build in /nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2...
/nix/store/whjp2kp8vkfkyy1rm55y1p0sr1n6j65z-libdvbpsi-1.3.2
```
