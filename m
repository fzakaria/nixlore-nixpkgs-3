From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 18:28:12 +0000
Message-ID: <38566.c379489610@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379489610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38566&attempt_id=802b0038-4147-4aa8-9129-58d308679b22)

Attempted: python3Packages.jupyterlab

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-python3.6-jupyterlab-0.31.12.drv-0 in /nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12...
wrapping `/nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12/bin/jlpm'...
wrapping `/nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12/bin/jupyter-labhub'...
wrapping `/nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12/bin/jupyter-lab'...
wrapping `/nix/store/8inm9adsvgsj649bjs3drcwnx7dzywc9-python3.6-jupyterlab-0.31.12/bin/jupyter-labextension'...
```
