From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 06:13:18 +0000
Message-ID: <40967.c391232106@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391232106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=86736283-d6ea-45d3-89a4-06f687b5de35)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on x86_64-linux: tests.ssh-keys

Partial log (click to expand)
```
client: exit status 0
test script finished in 70.80s
cleaning up
killing server (pid 593)
killing client (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/g895ynflli2iqgqmbg4nwhgnizcrs2cr-vm-test-run-nix-ssh-serve
/nix/store/gsb2gyjmz0pjb8f63wl55c1h6cxs3qwf-vm-test-run-openssh
/nix/store/hrhz3jdhn2k93fzf9l7q0ihcz8ic78rg-vm-test-run-initrd-network-ssh
```
