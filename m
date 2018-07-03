From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add consoleMode option
Date: Tue, 03 Jul 2018 13:16:52 +0000
Message-ID: <42877.c402153511@nixpkgs.nixlore.dev>
In-Reply-To: <42877@nixpkgs.nixlore.dev>
References: <42877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42877#issuecomment-402153511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42877&attempt_id=36e9b396-0bdd-4da1-b22d-c64e8d64d660)

Attempted: tests.installer.simpleUefiSystemdBoot

Partial log (click to expand)
```
machine: exit status 1
machine: output:
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/az4d2jdb77rsid9w8qfwdg9rgv3lix0n-vm-test-run-installer-simpleUefiSystemdBoot.drv' failed with exit code 255
error: build of '/nix/store/az4d2jdb77rsid9w8qfwdg9rgv3lix0n-vm-test-run-installer-simpleUefiSystemdBoot.drv' failed
```
