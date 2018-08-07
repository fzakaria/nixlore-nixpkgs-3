From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterlab 0.32.1 -> 0.33.7
Date: Tue, 07 Aug 2018 21:52:47 +0000
Message-ID: <44638.c411214800@nixpkgs.nixlore.dev>
In-Reply-To: <44638@nixpkgs.nixlore.dev>
References: <44638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44638#issuecomment-411214800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44638&attempt_id=36086104-2259-4e74-a0af-90b8fb065676)

Attempted: python3.pkgs.jupyterlab

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/lib  /nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/bin
patching script interpreter paths in /nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7
checking for references to /build in /nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7...
wrapping `/nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/bin/jlpm'...
wrapping `/nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/bin/jupyter-labhub'...
wrapping `/nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/bin/jupyter-lab'...
wrapping `/nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7/bin/jupyter-labextension'...
/nix/store/k8bd7304p54yqcsfrf8hah03cg4ask62-python3.6-jupyterlab-0.33.7
```
