From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.nspawn: fix missing suffix
Date: Sat, 21 Apr 2018 20:14:24 +0000
Message-ID: <27117.c383326578@nixpkgs.nixlore.dev>
In-Reply-To: <27117@nixpkgs.nixlore.dev>
References: <27117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27117#issuecomment-383326578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27117&attempt_id=91db00d0-dd4f-40c2-a272-f2d9081a7252)

Attempted: tests.systemd

Partial log (click to expand)
```
machine# [   11.104949] dhcpcd[771]: eth0: Router Advertisement from fe80::2
machine# [   11.106561] dhcpcd[771]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 34.33s
cleaning up
killing machine (pid 618)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/541i2wn959yjx94y54yyybiamrxvry7p-vm-test-run-systemd
```
