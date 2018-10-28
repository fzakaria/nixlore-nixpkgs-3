From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.11.4
Date: Sun, 28 Oct 2018 00:04:40 +0000
Message-ID: <49297.c433665271@nixpkgs.nixlore.dev>
In-Reply-To: <49297@nixpkgs.nixlore.dev>
References: <49297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49297#issuecomment-433665271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49297&attempt_id=1dbc3c94-62e5-4832-bee4-81c8945248bc)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
test script finished in 99.66s
cleaning up
killing machine2 (pid 597)
killing machine1 (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/iqzhh4q6g6i618yry218lc04m7diqb6q-vm-test-run-kubernetes-rbac-singlenode
/nix/store/35fvw4fxqddklad7h93c1z9rxglxk5gp-vm-test-run-kubernetes-dns-singlenode
/nix/store/s6r2zncxbxn40vf9hjilylhj96hy27gh-vm-test-run-kubernetes-rbac-multinode
/nix/store/jj3d7nxaiw3nsd1ca9mkqa7q31zqfwjc-vm-test-run-kubernetes-dns-multinode
```
