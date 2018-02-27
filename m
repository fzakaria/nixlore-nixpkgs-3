From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcomp: 3.5.0.32 -> 3.5.0.33
Date: Tue, 27 Feb 2018 06:25:23 +0000
Message-ID: <35820.c368761146@nixpkgs.nixlore.dev>
In-Reply-To: <35820@nixpkgs.nixlore.dev>
References: <35820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35820#issuecomment-368761146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35820&attempt_id=af0e533d-f027-4071-87af-7960fbc9411c)

Partial log (click to expand)
```
ldconfig: Warning: ignoring configuration file that cannot be opened: /nix/store/g4xzhvdrzmqqhl0byb70hvp8gzyw72qq-glibc-2.26-131/etc/ld.so.conf: No such file or directory
ldconfig: Can't create temporary cache file /nix/store/g4xzhvdrzmqqhl0byb70hvp8gzyw72qq-glibc-2.26-131/etc/ld.so.cache~: Permission denied
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33
shrinking /nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33/lib/libXcomp.so.3.5.0.33
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33/lib
patching script interpreter paths in /nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33
checking for references to /build in /nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33...
/nix/store/m5j0g1xp3axd6qcl42s1pml5ncfas6hg-libxcomp-3.5.0.33
```
