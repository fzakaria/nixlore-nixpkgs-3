From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Mon, 12 Nov 2018 19:03:15 +0000
Message-ID: <49721.c437993465@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-437993465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=1c185e85-cab4-40a6-b76c-89af21caa875)

Attempted: python36Packages.ipython, python36Packages.prompt_toolkit, python36Packages.notebook, python36Packages.prompt_toolkit, python36Packages.ipykernel, python36Packages.jupyterlab_server, python36Packages.jupyterlab, python36Packages.jupyterhub

Partial log (click to expand)
```
wrapping `/nix/store/wgddy7vaqv26gzn5i8b5f1b58lnzci7g-python3.6-jupyterlab-0.35.4/bin/jupyter-labhub'...
wrapping `/nix/store/wgddy7vaqv26gzn5i8b5f1b58lnzci7g-python3.6-jupyterlab-0.35.4/bin/jlpm'...
/nix/store/q72mmmmyphbrkmm2z1zpa1xxrrjnq1hk-python3.6-ipython-7.1.1
/nix/store/hishzg08ilk33b54p21vd8dy5kfnihvr-python3.6-prompt_toolkit-2.0.7
/nix/store/rwff97q6hxxl47by39qwnsyq2jlxfq4l-python3.6-notebook-5.7.0
/nix/store/hishzg08ilk33b54p21vd8dy5kfnihvr-python3.6-prompt_toolkit-2.0.7
/nix/store/q4q5yhwqvqmm03aklzydv5nvgg3p3zph-python3.6-ipykernel-5.1.0
/nix/store/b92jrs0aiy6k7r1x5jqff8i0ffcp489f-python3.6-jupyterlab_server-0.2.0
/nix/store/wgddy7vaqv26gzn5i8b5f1b58lnzci7g-python3.6-jupyterlab-0.35.4
/nix/store/49xcck1af14bcls1j7qkbiw54yprz9xs-python3.6-jupyterhub-0.9.4
```
