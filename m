From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.184 -> 1.185
Date: Fri, 31 Aug 2018 05:41:27 +0000
Message-ID: <45845.c417557750@nixpkgs.nixlore.dev>
In-Reply-To: <45845@nixpkgs.nixlore.dev>
References: <45845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45845#issuecomment-417557750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45845&attempt_id=2dd09da5-daed-4eb8-9944-6c2092f6eec0)

Attempted: bdf2psf

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1a0rwm2mmkl44jwqn9rhjxaq8v74y4j1-bdf2psf-1.185
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a0rwm2mmkl44jwqn9rhjxaq8v74y4j1-bdf2psf-1.185/bin
patching script interpreter paths in /nix/store/1a0rwm2mmkl44jwqn9rhjxaq8v74y4j1-bdf2psf-1.185
checking for references to /build in /nix/store/1a0rwm2mmkl44jwqn9rhjxaq8v74y4j1-bdf2psf-1.185...
/nix/store/1a0rwm2mmkl44jwqn9rhjxaq8v74y4j1-bdf2psf-1.185
```
