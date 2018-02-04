From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sun, 04 Feb 2018 20:10:09 +0000
Message-ID: <34526.c362935497@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362935497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=6c2d0665-c46a-4c6c-aa20-55630243ff2d)

Partial log (click to expand)
```
machine# [    0.639765] clocksource: Switched to clocksource arch_sys_counter
machine# [    0.673799] VFS: Disk quotas dquot_6.6.0
error: OCR failed with exit code 1 at /nix/store/gka8j27d6g1h1naf0dnmdnxvr3p7angk-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 586.
OCR failed with exit code 1 at /nix/store/gka8j27d6g1h1naf0dnmdnxvr3p7angk-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 586.
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/3p7mfnyky3kyqwhshcim68wsfssisv6s-vm-test-run-plasma5.drv' failed with exit code 2
error: build of '/nix/store/3p7mfnyky3kyqwhshcim68wsfssisv6s-vm-test-run-plasma5.drv' failed
```
