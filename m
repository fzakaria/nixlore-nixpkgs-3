From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.12.0
Date: Sun, 30 Sep 2018 18:16:08 +0000
Message-ID: <47560.c425740162@nixpkgs.nixlore.dev>
In-Reply-To: <47560@nixpkgs.nixlore.dev>
References: <47560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47560#issuecomment-425740162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47560&attempt_id=e1667e61-7c49-427c-96d8-b3170922b78e)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1: exit status 0
test script finished in 53.45s
cleaning up
killing machine1 (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ypcg1p3np2zmfch9qawsylk3sxmvpn7r-vm-test-run-kubernetes-rbac-singlenode
/nix/store/l5la0p7f542s6vjzvidahavz9is5yf7g-vm-test-run-kubernetes-dns-singlenode
/nix/store/p909aisgvpx1cwa9d2rp9f4yq2qx0brx-vm-test-run-kubernetes-rbac-multinode
/nix/store/zniicgb0z8mxdsjm64nycz31zczkq5ys-vm-test-run-kubernetes-dns-multinode
```
