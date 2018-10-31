From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Wed, 31 Oct 2018 13:18:25 +0000
Message-ID: <49516.c434683026@nixpkgs.nixlore.dev>
In-Reply-To: <49516@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#issuecomment-434683026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49516&attempt_id=48f15308-eae8-4426-bb96-9cca83879d4c)

Attempted: tests.kubernetes.dns.singlenode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1: running command: sync
machine1: exit status 0
test script finished in 344.75s
cleaning up
killing machine2 (pid 597)
killing machine1 (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xfznlhapy0j5r5kz38ppfv9jlzl1qs77-vm-test-run-kubernetes-dns-singlenode
/nix/store/0a2sriz43gyhql40178ask8l5lzpjhrw-vm-test-run-kubernetes-dns-multinode
```
