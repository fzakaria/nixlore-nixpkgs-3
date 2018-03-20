From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:33:29 +0000
Message-ID: <37459.c374665798@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374665798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=7ca66b72-323b-4723-8b62-eb742abdfde4)

Attempted: nix-serve

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3/libexec  /nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3/bin
patching script interpreter paths in /nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3
checking for references to /build in /nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3...
/nix/store/9j7bxf2v93py92cizh23d39k541sh01p-nix-serve-0.2-e4675e3
```
