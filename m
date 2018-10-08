From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add test for prometheus exporters
Date: Mon, 08 Oct 2018 15:25:13 +0000
Message-ID: <48055.c427877312@nixpkgs.nixlore.dev>
In-Reply-To: <48055@nixpkgs.nixlore.dev>
References: <48055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48055#issuecomment-427877312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48055&attempt_id=2f82f25b-4054-454a-a9f5-58c96b19216d)

Attempted: tests.prometheus-exporters

Partial log (click to expand)
```
varnish# [   25.537684] ACPI: Preparing to enter system sleep state S5
varnish# [   25.540337] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
12 out of 12 tests succeeded
test script finished in 282.25s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/zn4f0qr9d96rzjm2sy3rjq1x410pnvks-vm-test-run-prometheus-exporters
```
