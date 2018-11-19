From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.434 -> 0.10.446
Date: Mon, 19 Nov 2018 13:20:59 +0000
Message-ID: <50717.c439890291@nixpkgs.nixlore.dev>
In-Reply-To: <50717@nixpkgs.nixlore.dev>
References: <50717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50717#issuecomment-439890291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50717&attempt_id=d882c8f5-80c1-4cb7-9f6b-a921a0c5198c)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446/bin
patching script interpreter paths in /nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446
/nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446/share/jackett-0.10.446/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446...
/nix/store/2s2624x20yszxdim6b7bhnla5bnxr2mn-jackett-0.10.446
```
