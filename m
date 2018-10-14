From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-glib: 1.0.0 -> 2.0.0
Date: Sun, 14 Oct 2018 12:20:47 +0000
Message-ID: <48394.c429621939@nixpkgs.nixlore.dev>
In-Reply-To: <48394@nixpkgs.nixlore.dev>
References: <48394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48394#issuecomment-429621939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48394&attempt_id=be9aedd6-8736-4051-8324-1751f779b53a)

Attempted: libvirt-glib

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx5432mfzp9a3h9xb3anax36b7inlrx9-libvirt-glib-2.0.0/lib
patching script interpreter paths in /nix/store/fx5432mfzp9a3h9xb3anax36b7inlrx9-libvirt-glib-2.0.0
checking for references to /build in /nix/store/fx5432mfzp9a3h9xb3anax36b7inlrx9-libvirt-glib-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/r17l83gyxnrb8lbkppyysgl24ksjc0xx-libvirt-glib-2.0.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r17l83gyxnrb8lbkppyysgl24ksjc0xx-libvirt-glib-2.0.0-dev/lib
patching script interpreter paths in /nix/store/r17l83gyxnrb8lbkppyysgl24ksjc0xx-libvirt-glib-2.0.0-dev
checking for references to /build in /nix/store/r17l83gyxnrb8lbkppyysgl24ksjc0xx-libvirt-glib-2.0.0-dev...
/nix/store/fx5432mfzp9a3h9xb3anax36b7inlrx9-libvirt-glib-2.0.0
```
