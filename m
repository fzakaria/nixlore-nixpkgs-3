From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0rc4 -> 1.0.0rc5
Date: Wed, 07 Mar 2018 22:11:02 +0000
Message-ID: <36455.c371303233@nixpkgs.nixlore.dev>
In-Reply-To: <36455@nixpkgs.nixlore.dev>
References: <36455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36455#issuecomment-371303233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36455&attempt_id=51bdf56e-5065-4803-a502-9d7eefcdae65)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5k1nbk5jvmg1axx0pyji7pjybipaq2ch-runc-1.0.0-rc5/bin
patching script interpreter paths in /nix/store/5k1nbk5jvmg1axx0pyji7pjybipaq2ch-runc-1.0.0-rc5
checking for references to /build in /nix/store/5k1nbk5jvmg1axx0pyji7pjybipaq2ch-runc-1.0.0-rc5...
shrinking RPATHs of ELF executables and libraries in /nix/store/bvmyv2l4cfg6sxz28nxccb6b6siy6l3w-runc-1.0.0-rc5-man
gzipping man pages under /nix/store/bvmyv2l4cfg6sxz28nxccb6b6siy6l3w-runc-1.0.0-rc5-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bvmyv2l4cfg6sxz28nxccb6b6siy6l3w-runc-1.0.0-rc5-man
checking for references to /build in /nix/store/bvmyv2l4cfg6sxz28nxccb6b6siy6l3w-runc-1.0.0-rc5-man...
/nix/store/5k1nbk5jvmg1axx0pyji7pjybipaq2ch-runc-1.0.0-rc5
```
