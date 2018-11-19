From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.3 -> 2018.4
Date: Mon, 19 Nov 2018 15:03:54 +0000
Message-ID: <50734.c439923138@nixpkgs.nixlore.dev>
In-Reply-To: <50734@nixpkgs.nixlore.dev>
References: <50734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50734#issuecomment-439923138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50734&attempt_id=f8efdeca-fb6f-40ba-8967-9d585e225915)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4
shrinking /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/lib/libgromacs.so.3.4.0
shrinking /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/bin/gmx
gzipping man pages under /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/lib  /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4/bin
patching script interpreter paths in /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4
checking for references to /build in /nix/store/xjyfsi73f8wxgy881q8i4sic0355bxzb-gromacs-2018.4...
```
