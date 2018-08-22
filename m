From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Wed, 22 Aug 2018 00:20:42 +0000
Message-ID: <45449.c414864175@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414864175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45449&attempt_id=00ad5a8a-7a62-47d7-97b4-3c808c1e19eb)

Attempted: patchelf, patchelfUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509
shrinking /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509/bin/patchelf
gzipping man pages under /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509/bin
patching script interpreter paths in /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509
checking for references to /build in /nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509...
```
