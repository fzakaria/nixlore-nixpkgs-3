From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add test for prometheus exporters
Date: Mon, 08 Oct 2018 15:26:00 +0000
Message-ID: <48055.c427877606@nixpkgs.nixlore.dev>
In-Reply-To: <48055@nixpkgs.nixlore.dev>
References: <48055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48055#issuecomment-427877606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48055&attempt_id=3e404b0e-722a-49be-96b2-1bc37adbfcc1)

Attempted: tests.prometheus-exporters

Partial log (click to expand)
```
varnish# [   32.487875] systemd-shutdown[1]: Detaching DM devices.
varnish# [   32.499303] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
12 out of 12 tests succeeded
test script finished in 352.56s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/wc1qzkjfnqya31597kxyyp5k8jwp2vy3-vm-test-run-prometheus-exporters
```
