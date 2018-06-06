From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.12.9 -> 3.12.10
Date: Wed, 06 Jun 2018 09:52:00 +0000
Message-ID: <41555.c395012865@nixpkgs.nixlore.dev>
In-Reply-To: <41555@nixpkgs.nixlore.dev>
References: <41555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41555#issuecomment-395012865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41555&attempt_id=08405271-0205-4b1e-82dd-4960e1c7cfe6)

Attempted: ipopt

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/Ipopt-3.12.10'
make[1]: Leaving directory '/build/Ipopt-3.12.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6748l35g9dz7z77wqwal99ylrhn87liv-ipopt-3.12.10
shrinking /nix/store/6748l35g9dz7z77wqwal99ylrhn87liv-ipopt-3.12.10/lib/libipopt.so.1.10.10
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6748l35g9dz7z77wqwal99ylrhn87liv-ipopt-3.12.10/lib
patching script interpreter paths in /nix/store/6748l35g9dz7z77wqwal99ylrhn87liv-ipopt-3.12.10
checking for references to /build in /nix/store/6748l35g9dz7z77wqwal99ylrhn87liv-ipopt-3.12.10...
```
