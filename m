From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.1.0 -> 7.2.0
Date: Mon, 29 Oct 2018 13:28:55 +0000
Message-ID: <49391.c433909698@nixpkgs.nixlore.dev>
In-Reply-To: <49391@nixpkgs.nixlore.dev>
References: <49391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49391#issuecomment-433909698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49391&attempt_id=b901909b-0096-4b31-bb4d-43efac54b8a6)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0/man to /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0
shrinking /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0/bin/fd
gzipping man pages under /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0/bin
patching script interpreter paths in /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0
checking for references to /build in /nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0...
/nix/store/lw8ycbznfnly45qywp54787nvavyg49i-fd-7.2.0
```
