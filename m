From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.1 -> 0.1.2
Date: Fri, 12 Oct 2018 02:39:34 +0000
Message-ID: <48226.c429184992@nixpkgs.nixlore.dev>
In-Reply-To: <48226@nixpkgs.nixlore.dev>
References: <48226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48226#issuecomment-429184992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48226&attempt_id=59fd7181-4759-4e6e-888a-bcd237e480fd)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2
shrinking /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2/bin/nix-index
shrinking /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2/bin/nix-locate
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2
/nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2...
/nix/store/6kr855pddi41hy13i7aaa2vdb4c0id83-nix-index-0.1.2
```
