From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 08:23:11 +0000
Message-ID: <37975.c376803165@nixpkgs.nixlore.dev>
In-Reply-To: <37975@nixpkgs.nixlore.dev>
References: <37975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37975#issuecomment-376803165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37975&attempt_id=e6c76c8c-bb6b-4167-beef-e998179cbae9)

Attempted: mate.pluma

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/lib  /nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/libexec  /nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/bin
patching script interpreter paths in /nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/remove-trailing-spaces: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/build: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/switch-c: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/search-recursive: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/run-command: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/share/pluma/plugins/externaltools/tools/open-terminal-here: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1/libexec/pluma/.pluma-bugreport.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-pluma-1.20.1.drv-0 in /nix/store/a8hl0096nc0yqb543a9nc8s20jnkv10m-pluma-1.20.1...
```
