From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Sat, 31 Mar 2018 20:10:44 +0000
Message-ID: <38228.c377719925@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-377719925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=11f30299-5641-4e71-8b2a-b57a92263da2)

Attempted: kubernetes

Partial log (click to expand)
```
    cmd/genkubedocs
    cmd/genman
    cmd/genyaml
make: Leaving directory '/build/source'
installing
patching script interpreter paths in /nix/store/wfm5zqyhl1al872s55nask4xa9lls6p4-kubernetes-1.9.1/bin/kube-addons
/nix/store/wfm5zqyhl1al872s55nask4xa9lls6p4-kubernetes-1.9.1/bin/kube-addons: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/yq16vcdl95kfqjzq23lxhin38i3whlyj-stdenv-linux/setup: line 1233: /share/zsh/site-functions/_kubectl: No such file or directory
builder for '/nix/store/3igc8z9j87c0cnrk5q2scx6y1hpibgpz-kubernetes-1.9.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/3igc8z9j87c0cnrk5q2scx6y1hpibgpz-kubernetes-1.9.1.drv' failed
```
