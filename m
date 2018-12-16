From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: don't enable all alpha feature gates for the kubernetes tests
Date: Sun, 16 Dec 2018 12:59:37 +0000
Message-ID: <52365.c447641462@nixpkgs.nixlore.dev>
In-Reply-To: <52365@nixpkgs.nixlore.dev>
References: <52365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52365#issuecomment-447641462
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does yes. :)
```
$ git rev-parse HEAD
d2048b0d7edcac82c199c0fb06f0f2359a2bb7ca

$ nix-build ./nixos/release.nix -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode
/nix/store/06w4x1ik0rl8hkc1j6xhw3asg0y7h84f-vm-test-run-kubernetes-rbac-singlenode
/nix/store/idn2r0mslmlbf9mq024383gm66ad1dd7-vm-test-run-kubernetes-rbac-multinode
/nix/store/yqw2vdsf3prhiw59q6xvzwfbydfnfw7w-vm-test-run-kubernetes-dns-singlenode
/nix/store/zwvy7k15p0mfr2c0k1vqi3srmc5qavzz-vm-test-run-kubernetes-dns-multinode
```
