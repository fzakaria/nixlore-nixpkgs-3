From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Sat, 31 Mar 2018 20:15:25 +0000
Message-ID: <38228.c377720224@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-377720224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=085c24bd-cdf5-4ec5-aa66-dfd6ebcedd30)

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
building of '/nix/store/nmxaz5ahg3mrppsw2155x8h6kjzafi9q-kubernetes-1.9.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/nmxaz5ahg3mrppsw2155x8h6kjzafi9q-kubernetes-1.9.1.drv' failed
```
