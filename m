From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Mon, 12 Nov 2018 19:00:31 +0000
Message-ID: <49721.c437992667@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-437992667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=641b2ab8-9538-42e8-89db-3bd3d6ab8564)

Attempted: python36Packages.ipython, python36Packages.prompt_toolkit, python36Packages.notebook, python36Packages.prompt_toolkit, python36Packages.ipykernel, python36Packages.jupyterlab_server, python36Packages.jupyterlab, python36Packages.jupyterhub

Partial log (click to expand)
```
wrapping `/nix/store/x0g0i3y075mvcsj3n43s36nd7hjmgc2y-python3.6-jupyterlab-0.35.4/bin/jupyter-lab'...
wrapping `/nix/store/x0g0i3y075mvcsj3n43s36nd7hjmgc2y-python3.6-jupyterlab-0.35.4/bin/jlpm'...
/nix/store/7l5p0w4821cnyf0g3qpri4sq1mmclza5-python3.6-ipython-7.1.1
/nix/store/hl13kcjqdj2p60qyrrmkzlklkl3nh07j-python3.6-prompt_toolkit-2.0.7
/nix/store/2658f1j7yrcbkfw126wmxflpva0ccirl-python3.6-notebook-5.7.0
/nix/store/hl13kcjqdj2p60qyrrmkzlklkl3nh07j-python3.6-prompt_toolkit-2.0.7
/nix/store/kshdyxn4cda7bdh8iq3603y9bw4wsk1l-python3.6-ipykernel-5.1.0
/nix/store/kfhhhi11fzhls9pf79n9nqysycpgys8c-python3.6-jupyterlab_server-0.2.0
/nix/store/x0g0i3y075mvcsj3n43s36nd7hjmgc2y-python3.6-jupyterlab-0.35.4
/nix/store/f9c1sjc2vk30h1sqb76jf6q03slm647s-python3.6-jupyterhub-0.9.4
```
