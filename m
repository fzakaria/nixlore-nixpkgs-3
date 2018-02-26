From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-wrapper: 0.3 -> 0.4.0
Date: Mon, 26 Feb 2018 04:21:47 +0000
Message-ID: <35613.c368386380@nixpkgs.nixlore.dev>
In-Reply-To: <35613@nixpkgs.nixlore.dev>
References: <35613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35613#issuecomment-368386380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35613&attempt_id=ae9a4e1f-676a-4d33-98dc-574fa488b166)

Partial log (click to expand)
```
install -p dnscrypt-wrapper '/nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0/sbin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0
shrinking /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0/sbin/dnscrypt-wrapper
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0/sbin
patching script interpreter paths in /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0
checking for references to /build in /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0...
moving /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0/sbin/* to /nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0/bin
/nix/store/21wlrs5145kcnpyyxgcsv8a1nc5bn7ar-dnscrypt-wrapper-0.4.0
```
