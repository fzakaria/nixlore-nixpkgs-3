From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 13:22:37 +0000
Message-ID: <40967.c391344503@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391344503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=96c63e9e-2109-41b5-accc-d55248fbe8b3)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on aarch64-linux: tests.ssh-keys

Partial log (click to expand)
```
test script finished in 34.46s
cleaning up
killing client (pid 627)
killing server_lazy (pid 640)
killing server (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/r12226dsg9hb9ap6zbp01d1nyjq7m3rr-vm-test-run-nix-ssh-serve
/nix/store/zwf6vck0841hhc33zvg8lsmjb66v4lw7-vm-test-run-openssh
/nix/store/mm09imh7bjyca6r625f31skaj3dvqr0z-vm-test-run-initrd-network-ssh
```
