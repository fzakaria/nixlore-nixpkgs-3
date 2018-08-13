From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: switch to binutils-unwrapped
Date: Mon, 13 Aug 2018 21:30:27 +0000
Message-ID: <44881.c412671553@nixpkgs.nixlore.dev>
In-Reply-To: <44881@nixpkgs.nixlore.dev>
References: <44881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44881#issuecomment-412671553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44881&attempt_id=dbe57dbb-fcdf-4b58-a78a-79b82670c706)

Attempted: checksec

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/03jhdq1cpxqsg8jr83c7h8nakh5kmn8v-checksec-1.5
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/03jhdq1cpxqsg8jr83c7h8nakh5kmn8v-checksec-1.5/bin
patching script interpreter paths in /nix/store/03jhdq1cpxqsg8jr83c7h8nakh5kmn8v-checksec-1.5
checking for references to /build in /nix/store/03jhdq1cpxqsg8jr83c7h8nakh5kmn8v-checksec-1.5...
/nix/store/03jhdq1cpxqsg8jr83c7h8nakh5kmn8v-checksec-1.5
```
