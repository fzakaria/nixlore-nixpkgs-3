From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.12.0 -> 3.13.0
Date: Wed, 28 Feb 2018 18:24:36 +0000
Message-ID: <36091.c369334369@nixpkgs.nixlore.dev>
In-Reply-To: <36091@nixpkgs.nixlore.dev>
References: <36091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36091#issuecomment-369334369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36091&attempt_id=9067e300-dafb-4a4a-b621-de10e689fc0c)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vf24dsnm0axhyi9dv41x3fc8di0zjk4x-wolfssl-3.13.0-doc
checking for references to /build in /nix/store/vf24dsnm0axhyi9dv41x3fc8di0zjk4x-wolfssl-3.13.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/i6q4r5f9swdncxcwmhmhr463y0sn4wj2-wolfssl-3.13.0-lib
shrinking /nix/store/i6q4r5f9swdncxcwmhmhr463y0sn4wj2-wolfssl-3.13.0-lib/lib/libwolfssl.so.15.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6q4r5f9swdncxcwmhmhr463y0sn4wj2-wolfssl-3.13.0-lib/lib
patching script interpreter paths in /nix/store/i6q4r5f9swdncxcwmhmhr463y0sn4wj2-wolfssl-3.13.0-lib
checking for references to /build in /nix/store/i6q4r5f9swdncxcwmhmhr463y0sn4wj2-wolfssl-3.13.0-lib...
/nix/store/4jk8xcyh68c4kzmvpgl10ckmj1m9sfs9-wolfssl-3.13.0
```
