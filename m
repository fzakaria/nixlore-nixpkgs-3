From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Wed, 14 Feb 2018 20:57:35 +0000
Message-ID: <34600.c365742735@nixpkgs.nixlore.dev>
In-Reply-To: <34600@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#issuecomment-365742735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34600&attempt_id=1e4f1c9f-0f0c-4e3c-9571-43db6dac469a)

Partial log (click to expand)
```
/build/source/Sil/src/util.c:238: warning: the use of `tmpnam' is dangerous, better use `mkstemp'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0
shrinking /nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0/bin/.sil-wrapped
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0/bin
patching script interpreter paths in /nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0
checking for references to /build in /nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0...
/nix/store/2i9sqpfwm2l3g1m4pl602wyhr0z3jhy5-Sil-1.3.0
```
