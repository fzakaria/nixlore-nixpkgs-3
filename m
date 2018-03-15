From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xca: 1.4.0 -> 1.4.1
Date: Thu, 15 Mar 2018 20:17:36 +0000
Message-ID: <37143.c373509120@nixpkgs.nixlore.dev>
In-Reply-To: <37143@nixpkgs.nixlore.dev>
References: <37143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37143#issuecomment-373509120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37143&attempt_id=e94c4f47-b9ca-46fd-9f1b-f05870917a31)

Attempted: xca

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1
shrinking /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1/bin/xca
shrinking /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1/bin/xca_db_stat
gzipping man pages under /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1/bin
patching script interpreter paths in /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1
checking for references to /build in /nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1...
postPatchMkspecs
/nix/store/44wjlznqsa7qr5ni96ggn4m4cc1n2q7b-xca-1.4.1
```
