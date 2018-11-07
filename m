From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.2 -> 5.2.4 (18.09)
Date: Wed, 07 Nov 2018 03:15:41 +0000
Message-ID: <49851.c436490317@nixpkgs.nixlore.dev>
In-Reply-To: <49851@nixpkgs.nixlore.dev>
References: <49851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49851#issuecomment-436490317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49851&attempt_id=bca6e414-735a-459f-a160-91b072001956)

Attempted: dbeaver

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4
shrinking /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4/dbeaver/plugins/org.eclipse.equinox.security.linux.x86_64_1.1.100.v20180827-1235/libkeystorelinuxnative.so
shrinking /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.800.v20180827-1352/eclipse_1705.so
shrinking /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4/bin
patching script interpreter paths in /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4
checking for references to /build in /nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4...
/nix/store/zx10355x3l23l0l98w0nvq09q6841nxs-dbeaver-ce-5.2.4
```
