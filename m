From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sun, 04 Feb 2018 20:15:04 +0000
Message-ID: <34526.c362935877@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362935877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=none)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 1420.05s
cleaning up
killing machine (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-plasma5.drv-0/vde1.ctl': Directory not empty
/nix/store/kf3fbwjfsxfb5a3nwls7dpx9dlffrk0j-vm-test-run-plasma5
```
