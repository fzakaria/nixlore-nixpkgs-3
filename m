From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Mon, 26 Feb 2018 23:04:06 +0000
Message-ID: <35622.c368683013@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-368683013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35622&attempt_id=330b896f-b343-413c-b1c3-7f8110c02c90)

Partial log (click to expand)
```
cleaning up
killing router (pid 595)
killing client (pid 606)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exitingvde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-OneInterfaceDHCP-Networking-Scripted.drv-0/vde3.ctl': Directory not empty

vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-OneInterfaceDHCP-Networking-Scripted.drv-0/vde2.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-OneInterfaceDHCP-Networking-Scripted.drv-0/vde1.ctl': Directory not empty
/nix/store/s3lg0kji40i0x00da9n8n425lxdy5i01-vm-test-run-OneInterfaceDHCP-Networking-Scripted
```
