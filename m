From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add epeg
Date: Sat, 05 May 2018 05:30:42 +0000
Message-ID: <39881.c386780934@nixpkgs.nixlore.dev>
In-Reply-To: <39881@nixpkgs.nixlore.dev>
References: <39881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39881#issuecomment-386780934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39881&attempt_id=c732c50b-ffc8-47f5-9734-0e0e1b3f122d)

Attempted: epeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042
shrinking /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042/lib/libepeg.so.0.9.1
shrinking /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042/bin/epeg
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042/lib  /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042/bin
patching script interpreter paths in /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042
checking for references to /build in /nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042...
/nix/store/az6mgbqwydakqjr7flhpqgkfryf08w4i-epeg-0.9.1.042
```
