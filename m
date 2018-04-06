From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Fri, 06 Apr 2018 16:39:37 +0000
Message-ID: <38513.c379308995@nixpkgs.nixlore.dev>
In-Reply-To: <38513@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#issuecomment-379308995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38513&attempt_id=9fe63c1d-1dac-4baf-a345-01b673fec5a5)

Attempted: clementine

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1
shrinking /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1/bin/clementine-tagreader
shrinking /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1/bin/clementine
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1/bin
patching script interpreter paths in /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1
checking for references to /build in /nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1...
/nix/store/xcr05zy9xr94ggsn1vvlfl4srn6sifmx-clementine-free-1.3.1
```
