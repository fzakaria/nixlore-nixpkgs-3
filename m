From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdffortran: 4.4.3 -> 4.4.4
Date: Wed, 21 Mar 2018 02:46:04 +0000
Message-ID: <37519.c374820189@nixpkgs.nixlore.dev>
In-Reply-To: <37519@nixpkgs.nixlore.dev>
References: <37519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37519#issuecomment-374820189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37519&attempt_id=56901573-b7a3-4053-a3e5-413e184d208c)

Attempted: netcdffortran

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4
shrinking /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4/lib/libnetcdff.so.6.1.1
gzipping man pages under /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4/lib  /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4/bin
patching script interpreter paths in /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4
/nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4/bin/nf-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4...
/nix/store/45yrb39jf3s9nfwckc1idf0ah6kghiwq-netcdf-fortran-4.4.4
```
