From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Sat, 10 Feb 2018 16:50:31 +0000
Message-ID: <34791.c364670884@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#issuecomment-364670884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34791&attempt_id=abaf0903-40b0-423d-a447-6cea67ea4b69)

Partial log (click to expand)
```
machine# [    7.467137] dhcpcd[763]: eth0: IAID 00:12:34:56
machine# [    7.467784] dhcpcd[763]: eth0: adding address fe80::5054:ff:fe12:3456
machine# [    7.681703] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
machine: exit status 0
test script finished in 8.57s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wc33p63rxdbgzffdbp0z4dps7wiy519l-vm-test-run-kernel-lts
```
