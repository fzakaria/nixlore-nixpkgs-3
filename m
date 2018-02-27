From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstalgia: 1.0.7 -> 1.1.1
Date: Tue, 27 Feb 2018 06:31:08 +0000
Message-ID: <35825.c368762136@nixpkgs.nixlore.dev>
In-Reply-To: <35825@nixpkgs.nixlore.dev>
References: <35825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35825#issuecomment-368762136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35825&attempt_id=8c08d020-826e-4706-ba88-3b78d341cf89)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/logstalgia-1.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1
shrinking /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1/bin/logstalgia
gzipping man pages under /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1/bin
patching script interpreter paths in /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1
checking for references to /build in /nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1...
/nix/store/lnqhw37xv77vpfj4cw2zx590rr5pb6wk-logstalgia-1.1.1
```
