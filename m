From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 16:30:58 +0000
Message-ID: <50846.c440337487@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#issuecomment-440337487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50846&attempt_id=d0fec93b-71d6-4d61-8d9b-f0a2049e91ca)

Attempted: openssl, openssl_1_1

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/560mpmbnmfpxyy58hzcz0zrlg05vdrz5-openssl-1.0.2q
checking for references to /build/ in /nix/store/560mpmbnmfpxyy58hzcz0zrlg05vdrz5-openssl-1.0.2q...
shrinking RPATHs of ELF executables and libraries in /nix/store/syiv25dvm3q6badm2mm9csjw6jdp6x01-openssl-1.0.2q-man
gzipping man pages under /nix/store/syiv25dvm3q6badm2mm9csjw6jdp6x01-openssl-1.0.2q-man/share/man/
patching script interpreter paths in /nix/store/syiv25dvm3q6badm2mm9csjw6jdp6x01-openssl-1.0.2q-man
checking for references to /build/ in /nix/store/syiv25dvm3q6badm2mm9csjw6jdp6x01-openssl-1.0.2q-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/fbdr7fixps5ihc6alb615sqgi0jb26y6-openssl-1.0.2q-debug
patching script interpreter paths in /nix/store/fbdr7fixps5ihc6alb615sqgi0jb26y6-openssl-1.0.2q-debug
checking for references to /build/ in /nix/store/fbdr7fixps5ihc6alb615sqgi0jb26y6-openssl-1.0.2q-debug...
error: build of '/nix/store/3yp37ajvb82s8w1spk7nh3vilhkb72i3-openssl-1.1.1a.drv' failed
```
