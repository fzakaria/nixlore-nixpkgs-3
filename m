From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.3 -> 2018.4
Date: Tue, 20 Nov 2018 04:03:59 +0000
Message-ID: <50826.c440130474@nixpkgs.nixlore.dev>
In-Reply-To: <50826@nixpkgs.nixlore.dev>
References: <50826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50826#issuecomment-440130474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50826&attempt_id=b596e9d0-0cfa-4c27-89ea-a14650f3089a)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4
shrinking /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4/sbin/batctl
gzipping man pages under /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4/sbin
patching script interpreter paths in /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4
checking for references to /build in /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4...
moving /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4/sbin/* to /nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4/bin
/nix/store/77m74dik7sbn0xilfvlh314k1dfba2kh-batctl-2018.4
```
