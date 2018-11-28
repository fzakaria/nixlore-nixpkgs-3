From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: install completions
Date: Wed, 28 Nov 2018 22:17:55 +0000
Message-ID: <51083.c442626361@nixpkgs.nixlore.dev>
In-Reply-To: <51083@nixpkgs.nixlore.dev>
References: <51083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51083#issuecomment-442626361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51083&attempt_id=87229b85-d56b-42d3-a14f-b4092ede5dc3)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5/bin
patching script interpreter paths in /nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5
/nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5...
/nix/store/vmcfp7p7nbz46jbsjbc4y1rxm2p71b7i-kubetail-1.6.5
```
