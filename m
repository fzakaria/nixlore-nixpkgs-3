From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: gnome2 cleanup
Date: Wed, 30 May 2018 07:05:29 +0000
Message-ID: <41173.c393052989@nixpkgs.nixlore.dev>
In-Reply-To: <41173@nixpkgs.nixlore.dev>
References: <41173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41173#issuecomment-393052989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41173&attempt_id=a6654b2c-ea58-4558-bb02-31e3217246d9)

Attempted: terminus

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3vsr9gxzrg55qxxximdfsj50qrqz5vf-terminus-1.0.0-alpha.42/bin
patching script interpreter paths in /nix/store/x3vsr9gxzrg55qxxximdfsj50qrqz5vf-terminus-1.0.0-alpha.42
/nix/store/x3vsr9gxzrg55qxxximdfsj50qrqz5vf-terminus-1.0.0-alpha.42/opt/Terminus/resources/builtin-plugins/terminus-terminal/node_modules/nan/doc/.build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/x3vsr9gxzrg55qxxximdfsj50qrqz5vf-terminus-1.0.0-alpha.42...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/x3vsr9gxzrg55qxxximdfsj50qrqz5vf-terminus-1.0.0-alpha.42
```
