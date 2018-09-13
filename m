From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 18.09: kubernetes: 1.10.5 -> 1.11.3
Date: Thu, 13 Sep 2018 10:14:04 +0000
Message-ID: <46598.c420956434@nixpkgs.nixlore.dev>
In-Reply-To: <46598@nixpkgs.nixlore.dev>
References: <46598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46598#issuecomment-420956434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46598&attempt_id=063ab2ff-b3da-4b23-aa60-eee3a2b7a604)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1: exit status 0
test script finished in 98.67s
cleaning up
killing machine1 (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0b4krfjz1d3svxby4ld5vpsc6jf10bsi-vm-test-run-kubernetes-rbac-singlenode
/nix/store/ic4xhrwf5wkylxnw02nzfvmzqv7pnxbg-vm-test-run-kubernetes-dns-singlenode
/nix/store/98mqrjawkrf6syxw8afv0sj60yqcw6jw-vm-test-run-kubernetes-rbac-multinode
/nix/store/sz71x99zqr5vn5cchh7yxzg85cv9gm81-vm-test-run-kubernetes-dns-multinode
```
