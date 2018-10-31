From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrcmp: init at 0.7
Date: Wed, 31 Oct 2018 14:59:59 +0000
Message-ID: <49330.c434720602@nixpkgs.nixlore.dev>
In-Reply-To: <49330@nixpkgs.nixlore.dev>
References: <49330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49330#issuecomment-434720602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49330&attempt_id=654ebf8b-88e6-4a75-8a9b-ef1be515d629)

Attempted: fstrcmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/5v1r0603xh8cbgppxz8d6cs05vpk7gpa-fstrcmp-0.7-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5v1r0603xh8cbgppxz8d6cs05vpk7gpa-fstrcmp-0.7-man
checking for references to /build in /nix/store/5v1r0603xh8cbgppxz8d6cs05vpk7gpa-fstrcmp-0.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dzxd4r879fq8pnx9b17rwldkmxrv86f5-fstrcmp-0.7-devman
gzipping man pages under /nix/store/dzxd4r879fq8pnx9b17rwldkmxrv86f5-fstrcmp-0.7-devman/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dzxd4r879fq8pnx9b17rwldkmxrv86f5-fstrcmp-0.7-devman
checking for references to /build in /nix/store/dzxd4r879fq8pnx9b17rwldkmxrv86f5-fstrcmp-0.7-devman...
/nix/store/q1ca20yw3h8fgz94pznmr8bvkgqzx3m4-fstrcmp-0.7
```
