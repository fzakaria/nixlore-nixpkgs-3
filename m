From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.4 -> 4.8
Date: Thu, 08 Mar 2018 02:16:38 +0000
Message-ID: <36472.c371355272@nixpkgs.nixlore.dev>
In-Reply-To: <36472@nixpkgs.nixlore.dev>
References: <36472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36472#issuecomment-371355272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36472&attempt_id=55d01515-2009-43a7-8543-4ed39fdc475f)

Partial log (click to expand)
```
moving /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/man to /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8
shrinking /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/sbin/bftpd
gzipping man pages under /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/sbin 
patching script interpreter paths in /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8
checking for references to /tmp/nix-build-bftpd-4.8.drv-0 in /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8...
moving /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/sbin/* to /nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8/bin
/nix/store/jl7d3l14s4p2f7r9mm9pij1ifpszkziv-bftpd-4.8
```
