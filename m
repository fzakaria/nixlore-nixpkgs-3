From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 20:10:33 +0000
Message-ID: <49776.c436760835@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436760835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=028707cd-5aca-4560-8eb6-56d79148b8d8)

Attempted: scs, gmsh, csdp, mxnet, scalapack

The following builds were skipped because they don't evaluate on x86_64-linux: magma

Partial log (click to expand)
```
-- Installing: /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2/share/man/man1/gmsh.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2
shrinking /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2/bin/gmsh
gzipping man pages under /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2/bin
patching script interpreter paths in /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2
checking for references to /build in /nix/store/jmsv8761d3ycpwghfmzg56i56rpy6c5a-gmsh-4.0.2...
error: build of '/nix/store/zcllzj9ifvfgf4307i2gmhr7inf2aqkg-mxnet-1.2.1.drv' failed
```
