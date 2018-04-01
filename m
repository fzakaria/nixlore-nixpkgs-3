From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sun, 01 Apr 2018 15:36:09 +0000
Message-ID: <38233.c377794945@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377794945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=62bebc6b-ac92-42c4-99a6-d6c0552b2655)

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
building of '/nix/store/0gjv8l2lp1ryn2a4z9p3saqqd1zscw19-kubernetes-1.9.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/0gjv8l2lp1ryn2a4z9p3saqqd1zscw19-kubernetes-1.9.1.drv' failed
```
