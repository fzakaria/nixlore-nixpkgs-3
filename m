From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 19:30:22 +0000
Message-ID: <36167.c369703455@nixpkgs.nixlore.dev>
In-Reply-To: <36167@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#issuecomment-369703455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36167&attempt_id=a866964c-3733-41c6-a279-ddef1d2a5482)

Partial log (click to expand)
```
 #  define __STDC_CONSTANT_MACROS

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13
shrinking /nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13/bin/untrunc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13/bin
patching script interpreter paths in /nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13
checking for references to /build in /nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13...
/nix/store/8v60i93lag663pibg7n6irgx662rmdsj-untrunc-2018.01.13
```
