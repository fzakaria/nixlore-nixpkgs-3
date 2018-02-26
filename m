From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 3.9 -> 4.0
Date: Mon, 26 Feb 2018 06:42:41 +0000
Message-ID: <35631.c368405224@nixpkgs.nixlore.dev>
In-Reply-To: <35631@nixpkgs.nixlore.dev>
References: <35631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35631#issuecomment-368405224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35631&attempt_id=c64c7824-8c47-4e05-ba06-057470f53fef)

Partial log (click to expand)
```
install -m 644 entr.1 /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0
shrinking /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0/bin/entr
gzipping man pages under /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0/bin
patching script interpreter paths in /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0
checking for references to /build in /nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0...
/nix/store/w5hc5zvkwyhps0s7pi12xx2wf2xb6s32-entr-4.0
```
