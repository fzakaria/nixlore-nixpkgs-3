From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterlab 0.32.1 -> 0.33.7
Date: Tue, 07 Aug 2018 21:59:09 +0000
Message-ID: <44638.c411216353@nixpkgs.nixlore.dev>
In-Reply-To: <44638@nixpkgs.nixlore.dev>
References: <44638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44638#issuecomment-411216353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44638&attempt_id=84341247-a782-4a1e-b223-94fe34043de8)

Attempted: python3.pkgs.jupyterlab

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/lib  /nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/bin
patching script interpreter paths in /nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7
checking for references to /build in /nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7...
wrapping `/nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/bin/jupyter-labhub'...
wrapping `/nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/bin/jupyter-labextension'...
wrapping `/nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/bin/jupyter-lab'...
wrapping `/nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7/bin/jlpm'...
/nix/store/fc6qfq7g0cc22krwiykj3rbrgcv7cn1g-python3.6-jupyterlab-0.33.7
```
