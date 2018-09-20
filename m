From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpfan: 2.0.2 -> 2.1.0
Date: Thu, 20 Sep 2018 15:41:46 +0000
Message-ID: <46998.c423231732@nixpkgs.nixlore.dev>
In-Reply-To: <46998@nixpkgs.nixlore.dev>
References: <46998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46998#issuecomment-423231732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46998&attempt_id=582e48ef-f8e1-436e-abbf-2e965e89f134)

Attempted: mbpfan

Partial log (click to expand)
```
gcc  -g -lm  src/strmap.o src/main.o src/mbpfan.o src/daemon.o src/settings.o src/minunit.o -lm -o bin/mbpfan
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0
shrinking /nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0/bin/mbpfan
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0/bin
patching script interpreter paths in /nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0
checking for references to /build in /nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0...
/nix/store/1xs04md37w4llpav2adsdkhlbxlwpxhc-mbpfan-2.1.0
```
