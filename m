From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glxinfo: 8.3.0 -> 8.4.0
Date: Thu, 20 Sep 2018 09:03:24 +0000
Message-ID: <46943.c423102911@nixpkgs.nixlore.dev>
In-Reply-To: <46943@nixpkgs.nixlore.dev>
References: <46943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46943#issuecomment-423102911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46943&attempt_id=9f823e8e-7954-474f-9f02-e2ed99f95818)

Attempted: glxinfo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0
shrinking /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0/bin/glxgears
shrinking /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0/bin/glxinfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0/bin
patching script interpreter paths in /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0
checking for references to /build in /nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0...
/nix/store/hhw6d8s64krdrgpdgvah5ka3fyhw0p7f-glxinfo-8.4.0
```
