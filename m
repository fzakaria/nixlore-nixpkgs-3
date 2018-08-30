From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.3.1 -> 1.4.1
Date: Thu, 30 Aug 2018 21:36:26 +0000
Message-ID: <45814.c417474962@nixpkgs.nixlore.dev>
In-Reply-To: <45814@nixpkgs.nixlore.dev>
References: <45814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45814#issuecomment-417474962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45814&attempt_id=ed880be1-7de5-4d91-bb58-f99971d2e5bc)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.4.pc '/nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1/share/pkgconfig'
make[2]: Leaving directory '/build/mdds-1.4.1'
make[1]: Leaving directory '/build/mdds-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1/lib
patching script interpreter paths in /nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1
checking for references to /build in /nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1...
/nix/store/dc6yp564a74z6x33q50izd4w3kikbq7v-mdds-1.4.1
```
