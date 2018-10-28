From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.8.6 -> 0.9.0
Date: Sun, 28 Oct 2018 10:31:32 +0000
Message-ID: <49306.c433693013@nixpkgs.nixlore.dev>
In-Reply-To: <49306@nixpkgs.nixlore.dev>
References: <49306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49306#issuecomment-433693013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49306&attempt_id=f1e450ad-63cc-4eff-9f96-c2b298e6c9b8)

Attempted: uriparser

Partial log (click to expand)
```
make[1]: Leaving directory '/build/uriparser-0.9.0/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0
shrinking /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0/bin/uriparse
shrinking /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0/lib/liburiparser.so.1.0.23
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0/lib  /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0/bin
patching script interpreter paths in /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0
checking for references to /build in /nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0...
/nix/store/ssqysl0zz9ymccd3jj5ny2i4rimid994-uriparser-0.9.0
```
