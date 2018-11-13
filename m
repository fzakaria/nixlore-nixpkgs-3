From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: init at 1.0.0
Date: Tue, 13 Nov 2018 15:35:52 +0000
Message-ID: <50314.c438309890@nixpkgs.nixlore.dev>
In-Reply-To: <50314@nixpkgs.nixlore.dev>
References: <50314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50314#issuecomment-438309890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50314&attempt_id=96fd8052-e31f-465e-9f54-26845b3d7d29)

Attempted: wl-clipboard

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0
shrinking /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0/bin/wl-paste
shrinking /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0/bin/wl-copy
gzipping man pages under /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0/bin
patching script interpreter paths in /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0
checking for references to /build in /nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0...
/nix/store/abh66w5b0ffk9cw8rrl0psapw5j80ck3-wl-clipboard-1.0.0
```
