From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.10pl1 -> 0.0.11
Date: Sun, 22 Jul 2018 01:22:33 +0000
Message-ID: <43941.c406834371@nixpkgs.nixlore.dev>
In-Reply-To: <43941@nixpkgs.nixlore.dev>
References: <43941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43941#issuecomment-406834371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43941&attempt_id=5330a9de-3532-4c19-a4bf-6d215e937deb)

Attempted: gp2c

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11
shrinking /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11/bin/gp2c
gzipping man pages under /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11/bin
patching script interpreter paths in /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11
/nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11...
/nix/store/5c0c6g67jgkr1r9nda7bipczxhjpbb64-gp2c-0.0.11
```
