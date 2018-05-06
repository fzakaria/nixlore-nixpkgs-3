From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node: Init mathjax, threejs
Date: Sun, 06 May 2018 10:02:13 +0000
Message-ID: <39405.c386867990@nixpkgs.nixlore.dev>
In-Reply-To: <39405@nixpkgs.nixlore.dev>
References: <39405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39405#issuecomment-386867990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39405&attempt_id=b5c0e6d3-8836-44eb-89b0-4d049defb8a4)

Attempted: nodePackages_8_x.mathjax, nodePackages_8_x.three

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dgi99s48xnm6c3gfyb2wlz3qaqd8by60-node-three-0.92.0
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/dgi99s48xnm6c3gfyb2wlz3qaqd8by60-node-three-0.92.0...
up to date in 0.218s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lxpizknqxwlldppf6p8jxwa2nqqq73gv-node-mathjax-2.7.4
patching script interpreter paths in /nix/store/lxpizknqxwlldppf6p8jxwa2nqqq73gv-node-mathjax-2.7.4
checking for references to /build in /nix/store/lxpizknqxwlldppf6p8jxwa2nqqq73gv-node-mathjax-2.7.4...
/nix/store/lxpizknqxwlldppf6p8jxwa2nqqq73gv-node-mathjax-2.7.4
/nix/store/dgi99s48xnm6c3gfyb2wlz3qaqd8by60-node-three-0.92.0
```
