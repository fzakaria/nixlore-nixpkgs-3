From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Wed, 04 Apr 2018 10:50:14 +0000
Message-ID: <38228.c378559419@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-378559419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=69530f28-28c0-4a90-bc20-fdea887e857e)

Attempted: kubernetes

Partial log (click to expand)
```
    cmd/kubectl
    cmd/kubelet
    cmd/kube-apiserver
    cmd/kube-controller-manager
    cmd/kube-proxy
    plugin/cmd/kube-scheduler
    test/e2e/e2e.test
    *******
building of '/nix/store/3bl1n6d0g7rmgm79s7a8y8rlzkspfzz5-kubernetes-1.9.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/3bl1n6d0g7rmgm79s7a8y8rlzkspfzz5-kubernetes-1.9.1.drv' failed
```
