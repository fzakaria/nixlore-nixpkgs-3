From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 28 Nov 2018 10:13:39 +0000
Message-ID: <51172.c442393267@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-442393267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51172&attempt_id=8b240864-9c23-4c74-bd81-853960552d03)

Attempted: pkgsCross.aarch64-multiplatform.buildPackages.swig

Partial log (click to expand)
```
Installation complete
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12
shrinking /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12/bin/ccache-swig
shrinking /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12/bin/swig
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12/bin
patching script interpreter paths in /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12
checking for references to /build/ in /nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12...
/nix/store/0mahqdy3q1hjazfcb2dw6cdzrmzhb8zp-swig-3.0.12
```
