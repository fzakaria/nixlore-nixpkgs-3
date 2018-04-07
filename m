From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 18:42:44 +0000
Message-ID: <38566.c379490451@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379490451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38566&attempt_id=623a16d9-4a26-4272-8da2-15b60a613341)

Attempted: python3Packages.jupyterlab

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12...
wrapping `/nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12/bin/jupyter-labhub'...
wrapping `/nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12/bin/jupyter-labextension'...
wrapping `/nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12/bin/jupyter-lab'...
wrapping `/nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12/bin/jlpm'...
/nix/store/w1jg8vyv7yn5hwpyymwl9avn6qawm3xl-python3.6-jupyterlab-0.31.12
```
