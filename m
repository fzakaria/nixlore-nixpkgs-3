From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcloudproviders: init at 0.2.5
Date: Mon, 05 Mar 2018 03:33:34 +0000
Message-ID: <36322.c370300666@nixpkgs.nixlore.dev>
In-Reply-To: <36322@nixpkgs.nixlore.dev>
References: <36322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36322#issuecomment-370300666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36322&attempt_id=73eefa87-471f-4f73-8b0d-d777c0391210)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zh2z8i8jchdbz4z5xrk40jrsszwyc0v9-libcloudproviders-0.2.5-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zh2z8i8jchdbz4z5xrk40jrsszwyc0v9-libcloudproviders-0.2.5-dev/lib
patching script interpreter paths in /nix/store/zh2z8i8jchdbz4z5xrk40jrsszwyc0v9-libcloudproviders-0.2.5-dev
checking for references to /build in /nix/store/zh2z8i8jchdbz4z5xrk40jrsszwyc0v9-libcloudproviders-0.2.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s0fs26c2z5b4skl5c588qlj63zq23nvf-libcloudproviders-0.2.5-devdoc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/s0fs26c2z5b4skl5c588qlj63zq23nvf-libcloudproviders-0.2.5-devdoc
checking for references to /build in /nix/store/s0fs26c2z5b4skl5c588qlj63zq23nvf-libcloudproviders-0.2.5-devdoc...
/nix/store/f6891gsvpphjmh3j8d2qwg43159ynsvk-libcloudproviders-0.2.5
```
