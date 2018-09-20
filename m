From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yabar: fix module & test
Date: Thu, 20 Sep 2018 10:43:31 +0000
Message-ID: <46954.c423135827@nixpkgs.nixlore.dev>
In-Reply-To: <46954@nixpkgs.nixlore.dev>
References: <46954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46954#issuecomment-423135827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46954&attempt_id=11c5ec65-b082-4197-831b-a4f7a08cdfe2)

Attempted: tests.yabar

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 77.62s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2c4c4adxf987aislmddiwamlpgxc60ak-vm-test-run-yabar
```
