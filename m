From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctmg: add 1.2
Date: Tue, 05 Jun 2018 19:05:58 +0000
Message-ID: <41492.c394824808@nixpkgs.nixlore.dev>
In-Reply-To: <41492@nixpkgs.nixlore.dev>
References: <41492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41492#issuecomment-394824808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41492&attempt_id=0719134f-9637-44ae-9f58-8f2e91c7b1b5)

Attempted: ctmg

Partial log (click to expand)
```
Run "sudo make install" to install ctmg
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2/bin
patching script interpreter paths in /nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2
/nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2/bin/ctmg: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2...
/nix/store/x5lwhpc7yv59djqlydban6np0qylawln-ctmg-1.2
```
