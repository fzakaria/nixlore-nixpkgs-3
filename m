From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.5 -> 1.11.3
Date: Wed, 12 Sep 2018 14:04:23 +0000
Message-ID: <46573.c420660502@nixpkgs.nixlore.dev>
In-Reply-To: <46573@nixpkgs.nixlore.dev>
References: <46573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46573#issuecomment-420660502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46573&attempt_id=c5674901-55a8-4882-8d43-b32373e37df6)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1: exit status 0
test script finished in 83.14s
cleaning up
killing machine1 (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/np2c4zfrrhrjg4772arh5dbjpjc3g3iv-vm-test-run-kubernetes-rbac-singlenode
/nix/store/99nncfp5nq5jlgp77dlzi57930j00df4-vm-test-run-kubernetes-dns-singlenode
/nix/store/47iax0npzcxjizirmzcsrciryjkvyx1y-vm-test-run-kubernetes-rbac-multinode
/nix/store/96h5fg49s29wpwkw5qpxh76bz8hhm9lk-vm-test-run-kubernetes-dns-multinode
```
