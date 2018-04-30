From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.6.0 -> 3.6.1
Date: Mon, 30 Apr 2018 21:30:31 +0000
Message-ID: <39754.c385534867@nixpkgs.nixlore.dev>
In-Reply-To: <39754@nixpkgs.nixlore.dev>
References: <39754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39754#issuecomment-385534867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39754&attempt_id=8fc46318-a093-4a29-8967-44964626e7ee)

Attempted: liquibase

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1/lib  /nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1/bin
patching script interpreter paths in /nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1
/nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1...
/nix/store/idf24mz7ih4lpzmq9j1qxr91q420a32v-liquibase-3.6.1
```
