From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netselect: 0.3 -> 0.4
Date: Mon, 12 Nov 2018 21:17:51 +0000
Message-ID: <50283.c438031805@nixpkgs.nixlore.dev>
In-Reply-To: <50283@nixpkgs.nixlore.dev>
References: <50283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50283#issuecomment-438031805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50283&attempt_id=e4b39d8f-52db-4393-bde6-e07f78880777)

Attempted: netselect

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4
shrinking /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4/bin/netselect
gzipping man pages under /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4/bin
patching script interpreter paths in /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4
/nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4/bin/netselect-apt: interpreter directive changed from "/bin/bash " to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4...
/nix/store/b5xvc6p393xc4s6p0582hchbqj8yprhl-netselect-0.4
```
