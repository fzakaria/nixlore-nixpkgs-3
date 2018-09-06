From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbutilxrm: 1.2 -> 1.3
Date: Thu, 06 Sep 2018 14:54:16 +0000
Message-ID: <46156.c419124507@nixpkgs.nixlore.dev>
In-Reply-To: <46156@nixpkgs.nixlore.dev>
References: <46156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46156#issuecomment-419124507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46156&attempt_id=c87f9b40-8912-4daa-8ba5-a4f3bde5f846)

Attempted: xcbutilxrm

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 include/xcb_xrm.h '/nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3/include/xcb'
make[1]: Leaving directory '/build/xcb-util-xrm-1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3
shrinking /nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3/lib/libxcb-xrm.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3/lib
patching script interpreter paths in /nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3
checking for references to /build in /nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3...
/nix/store/d9886wqn3ahyd52ycakw3aank32dg6a6-xcb-util-xrm-1.3
```
