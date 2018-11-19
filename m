From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.4 -> 5.2.5 (18.09)
Date: Mon, 19 Nov 2018 02:11:55 +0000
Message-ID: <50660.c439751232@nixpkgs.nixlore.dev>
In-Reply-To: <50660@nixpkgs.nixlore.dev>
References: <50660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50660#issuecomment-439751232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50660&attempt_id=0c1a8567-1cb5-4731-ab0d-3a61bd37e401)

Attempted: dbeaver

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5
shrinking /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5/dbeaver/plugins/org.eclipse.equinox.security.linux.x86_64_1.1.100.v20180827-1235/libkeystorelinuxnative.so
shrinking /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.800.v20180827-1352/eclipse_1705.so
shrinking /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5/bin
patching script interpreter paths in /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5
checking for references to /build in /nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5...
/nix/store/svlyqsg9vrk2nzj01l300dnb0br0nlai-dbeaver-ce-5.2.5
```
