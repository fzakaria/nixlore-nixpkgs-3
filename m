From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: drop DSA support, fixes #33381
Date: Thu, 15 Mar 2018 04:04:21 +0000
Message-ID: <36937.c373254133@nixpkgs.nixlore.dev>
In-Reply-To: <36937@nixpkgs.nixlore.dev>
References: <36937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36937#issuecomment-373254133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36937&attempt_id=1c89ce4f-e0ce-4c46-aa2a-ec3f8d046cf1)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on aarch64-linux: tests.ssh-keys

Partial log (click to expand)
```
test script finished in 53.63s
cleaning up
killing server_lazy (pid 627)
killing server (pid 639)
killing client (pid 651)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/pxh58hzsvr3z64qfizqp43m1ciinmhnf-vm-test-run-nix-ssh-serve
/nix/store/y93f0w54iw9yn640d0k1qbz34ysw74sm-vm-test-run-openssh
/nix/store/s4pcq162k7j9h66mifzvfsxglxhqvrw4-vm-test-run-initrd-network-ssh
```
