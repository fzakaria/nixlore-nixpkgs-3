From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.10 -> 1.4.13
Date: Fri, 28 Sep 2018 22:48:19 +0000
Message-ID: <47501.c425587145@nixpkgs.nixlore.dev>
In-Reply-To: <47501@nixpkgs.nixlore.dev>
References: <47501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47501#issuecomment-425587145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47501&attempt_id=2c746a10-164a-4c80-a465-297da599aa81)

Attempted: browsh

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin
shrinking /nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin/bin/browsh
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin/bin
patching script interpreter paths in /nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin
checking for references to /build in /nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/nbyck967ql56sdl1s3vhgym0650x042s-browsh-1.4.13-bin
```
