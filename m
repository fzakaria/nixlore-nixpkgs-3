From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Tue, 13 Nov 2018 14:21:58 +0000
Message-ID: <50186.c438282832@nixpkgs.nixlore.dev>
In-Reply-To: <50186@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#issuecomment-438282832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50186&attempt_id=e6078714-f65a-4112-92bc-2da2727f1213)

Attempted: nixosTests.cloud-init

Partial log (click to expand)
```
machine# [   27.658578] cloud-init[822]: |      o So++     |
machine# [   27.668179] cloud-init[822]: |      .o+@*..    |
machine: exit status 0
machine# [   27.673151] cloud-init[822]: |     o o=+.* o   |
test script finished in 28.79s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/byhj9prwz402sqgs6hfdbzfraarhqg0q-vm-test-run-unnamed
```
