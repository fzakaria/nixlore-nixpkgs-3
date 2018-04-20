From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.20.1 -> 1.21.0
Date: Fri, 20 Apr 2018 08:24:36 +0000
Message-ID: <39201.c383023108@nixpkgs.nixlore.dev>
In-Reply-To: <39201@nixpkgs.nixlore.dev>
References: <39201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39201#issuecomment-383023108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39201&attempt_id=b7a3d9d9-be1b-4b21-8d94-de76cddd0c30)

Attempted: mate.pluma

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/lib  /nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/libexec  /nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/bin
patching script interpreter paths in /nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/build: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/open-terminal-here: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/remove-trailing-spaces: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/run-command: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/search-recursive: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/share/pluma/plugins/externaltools/tools/switch-c: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0/libexec/pluma/.pluma-bugreport.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8c2chfp97vz9cvzd6ikn8p8xp3l9yz0l-pluma-1.21.0...
```
