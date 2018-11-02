From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.13.0 -> 1.14.0
Date: Fri, 02 Nov 2018 09:43:48 +0000
Message-ID: <49638.c435324486@nixpkgs.nixlore.dev>
In-Reply-To: <49638@nixpkgs.nixlore.dev>
References: <49638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49638#issuecomment-435324486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49638&attempt_id=1fa934d2-5c8e-4569-b302-da9ecb8e25ed)

Attempted: mupdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jd91m204j46fa1qywaizvlfwy73wlar1-mupdf-1.14.0-man
gzipping man pages under /nix/store/jd91m204j46fa1qywaizvlfwy73wlar1-mupdf-1.14.0-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jd91m204j46fa1qywaizvlfwy73wlar1-mupdf-1.14.0-man
checking for references to /build in /nix/store/jd91m204j46fa1qywaizvlfwy73wlar1-mupdf-1.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/d7fmszwdcqllzvcl9svzimjfgikjdzni-mupdf-1.14.0-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d7fmszwdcqllzvcl9svzimjfgikjdzni-mupdf-1.14.0-doc
checking for references to /build in /nix/store/d7fmszwdcqllzvcl9svzimjfgikjdzni-mupdf-1.14.0-doc...
/nix/store/bx9j4p95pqw9mpswznfyqyd6c0m458kq-mupdf-1.14.0-bin
```
