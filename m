From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calaos_installer: fix darwin install
Date: Thu, 13 Sep 2018 21:32:20 +0000
Message-ID: <46629.c421160151@nixpkgs.nixlore.dev>
In-Reply-To: <46629@nixpkgs.nixlore.dev>
References: <46629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46629#issuecomment-421160151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46629&attempt_id=3c3a67c7-27fb-42cb-8f9f-b5c1cb323212)

Attempted: calaos_installer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1
shrinking /nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1/bin/calaos_installer
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1/bin
patching script interpreter paths in /nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1
checking for references to /build in /nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/2kwvk4pilm6pv1mmsg62drhg3insvfc6-calaos_installer-3.1
```
