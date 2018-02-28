From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readosm: 1.0.0b -> 1.1.0
Date: Wed, 28 Feb 2018 17:31:31 +0000
Message-ID: <35993.c369317061@nixpkgs.nixlore.dev>
In-Reply-To: <35993@nixpkgs.nixlore.dev>
References: <35993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35993#issuecomment-369317061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35993&attempt_id=6b67741c-ebd2-44da-b275-05c022902c47)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/readosm-1.1.0'
make[1]: Leaving directory '/build/readosm-1.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0
shrinking /nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0/lib/libreadosm.so.1.0.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0/lib
patching script interpreter paths in /nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0
checking for references to /build in /nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0...
/nix/store/b1z5hhmsr6055q3rvqhbzwsaq4701pzc-readosm-1.1.0
```
