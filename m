From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-flash: 0.3.0 -> 0.3.3
Date: Tue, 27 Feb 2018 02:44:59 +0000
Message-ID: <35696.c368727984@nixpkgs.nixlore.dev>
In-Reply-To: <35696@nixpkgs.nixlore.dev>
References: <35696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35696#issuecomment-368727984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35696&attempt_id=3e96f017-89ed-4472-a6f1-74fc7b02648a)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/hal-flash-0.3.3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3
shrinking /nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3/lib/libhal.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3/lib
patching script interpreter paths in /nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3
checking for references to /build in /nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3...
/nix/store/lplpvxszrxw7snlra431ifkcpvykcd9m-hal-flash-0.3.3
```
