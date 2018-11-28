From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frontc: 3.4 -> 3.4.1
Date: Wed, 28 Nov 2018 08:28:10 +0000
Message-ID: <51167.c442361242@nixpkgs.nixlore.dev>
In-Reply-To: <51167@nixpkgs.nixlore.dev>
References: <51167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51167#issuecomment-442361242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51167&attempt_id=cad156d5-f44e-410a-9ffa-3941df32f5c6)

Attempted: libbap

Partial log (click to expand)
```
install -m644 _build/bap/libbap.so /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01/lib/
install -m644 _build/bap/generated/bap.h /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01/include/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01
shrinking /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01/lib/libbap.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01/lib
patching script interpreter paths in /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01
checking for references to /build in /nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01...
/nix/store/x34zb23kdd5jm1q6sxbw0jmzr7il4iy6-libbap-master-2018-03-01
```
