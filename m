From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.10.0 -> 0.10.2
Date: Fri, 24 Aug 2018 03:30:45 +0000
Message-ID: <45538.c415640576@nixpkgs.nixlore.dev>
In-Reply-To: <45538@nixpkgs.nixlore.dev>
References: <45538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45538#issuecomment-415640576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45538&attempt_id=59104547-afbe-493d-97ab-573d62b606fc)

Attempted: shaarli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bfki79vdk5sa97nxiirbcz7vqb0i7a8y-shaarli-0.10.2
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bfki79vdk5sa97nxiirbcz7vqb0i7a8y-shaarli-0.10.2
checking for references to /build in /nix/store/bfki79vdk5sa97nxiirbcz7vqb0i7a8y-shaarli-0.10.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/afl88x5cmqzsdqb0saqf0hlpk18zgqpd-shaarli-0.10.2-doc
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/afl88x5cmqzsdqb0saqf0hlpk18zgqpd-shaarli-0.10.2-doc
checking for references to /build in /nix/store/afl88x5cmqzsdqb0saqf0hlpk18zgqpd-shaarli-0.10.2-doc...
/nix/store/bfki79vdk5sa97nxiirbcz7vqb0i7a8y-shaarli-0.10.2
```
