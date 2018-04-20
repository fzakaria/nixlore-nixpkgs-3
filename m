From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.20.1 -> 1.21.0
Date: Fri, 20 Apr 2018 08:32:27 +0000
Message-ID: <39201.c383025425@nixpkgs.nixlore.dev>
In-Reply-To: <39201@nixpkgs.nixlore.dev>
References: <39201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39201#issuecomment-383025425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39201&attempt_id=e41b04ea-aa78-4370-ba1e-37ab6d000b95)

Attempted: mate.pluma

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/libexec/pluma/.pluma-bugreport.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/switch-c: interpreter directive changed from "/usr/bin/python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/search-recursive: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/run-command: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/remove-trailing-spaces: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/open-terminal-here: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0/share/pluma/plugins/externaltools/tools/build: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0...
/nix/store/spizvvbqwa38n2s46l1dinyrfxfxmdr2-pluma-1.21.0
```
