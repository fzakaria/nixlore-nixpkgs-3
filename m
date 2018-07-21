From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.8.1 -> 1.8.2
Date: Sat, 21 Jul 2018 12:25:13 +0000
Message-ID: <43885.c406793457@nixpkgs.nixlore.dev>
In-Reply-To: <43885@nixpkgs.nixlore.dev>
References: <43885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43885#issuecomment-406793457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43885&attempt_id=02c1df1a-d2e9-4aa7-a5dc-c3723fdca50b)

Attempted: gopass

Partial log (click to expand)
```
github.com/gopasspw/gopass
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dyvmk4wbj5sxcchkg4wykadnldbgx9h1-gopass-1.8.2-bin
shrinking /nix/store/dyvmk4wbj5sxcchkg4wykadnldbgx9h1-gopass-1.8.2-bin/bin/gopass
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyvmk4wbj5sxcchkg4wykadnldbgx9h1-gopass-1.8.2-bin/bin
patching script interpreter paths in /nix/store/dyvmk4wbj5sxcchkg4wykadnldbgx9h1-gopass-1.8.2-bin
checking for references to /build in /nix/store/dyvmk4wbj5sxcchkg4wykadnldbgx9h1-gopass-1.8.2-bin...
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
```
