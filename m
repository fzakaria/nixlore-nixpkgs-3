From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.109 -> 1.0.110
Date: Sat, 10 Nov 2018 10:37:26 +0000
Message-ID: <50155.c437574494@nixpkgs.nixlore.dev>
In-Reply-To: <50155@nixpkgs.nixlore.dev>
References: <50155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50155#issuecomment-437574494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50155&attempt_id=1b1934e5-1eb0-4eb6-9da6-a88e8ccbd428)

Attempted: debootstrap

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110/man to /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110
gzipping man pages under /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110/bin
patching script interpreter paths in /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110
/nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110/bin/.debootstrap-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110...
/nix/store/v3a8zim59paz9pv2xzn99vf4w6b3hm9h-debootstrap-1.0.110
```
