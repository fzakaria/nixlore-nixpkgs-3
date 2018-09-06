From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbutilxrm: 1.2 -> 1.3
Date: Thu, 06 Sep 2018 14:53:32 +0000
Message-ID: <46156.c419124228@nixpkgs.nixlore.dev>
In-Reply-To: <46156@nixpkgs.nixlore.dev>
References: <46156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46156#issuecomment-419124228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46156&attempt_id=0f976b1c-7d31-4381-a12b-4a5b3bba8821)

Attempted: xcbutilxrm

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 include/xcb_xrm.h '/nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3/include/xcb'
make[1]: Leaving directory '/build/xcb-util-xrm-1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3
shrinking /nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3/lib/libxcb-xrm.so.0.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3/lib
patching script interpreter paths in /nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3
checking for references to /build in /nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3...
/nix/store/kf3ffmyw7rc6iw0ndkbp1dv6w398mvw3-xcb-util-xrm-1.3
```
