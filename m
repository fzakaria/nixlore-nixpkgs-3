From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.4.0 -> 0.5.1
Date: Tue, 27 Feb 2018 05:21:22 +0000
Message-ID: <35752.c368751088@nixpkgs.nixlore.dev>
In-Reply-To: <35752@nixpkgs.nixlore.dev>
References: <35752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35752#issuecomment-368751088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35752&attempt_id=9b37b057-7950-4430-94a8-decf570b766b)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libchewing-0.5.1'
make[1]: Leaving directory '/build/libchewing-0.5.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1
shrinking /nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1/lib/libchewing.so.3.3.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1/lib
patching script interpreter paths in /nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1
checking for references to /build in /nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1...
/nix/store/awyvyh8w47v1cscrzd8g5xa8wil4vqgn-libchewing-0.5.1
```
