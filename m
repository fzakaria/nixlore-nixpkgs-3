From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Tue, 27 Feb 2018 00:09:58 +0000
Message-ID: <35622.c368697652@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-368697652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35622&attempt_id=b2170174-e778-4a19-a1c4-533455e76a47)

Partial log (click to expand)
```
killing router (pid 598)
killing client (pid 609)
vde_switch: vde_switch: EOF on stdin, cleaning up and exiting
EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-MACVLAN-Networking-Scripted.drv-0/vde3.ctl': Directory not empty
Could not remove ctl dir '/tmp/nix-build-vm-test-run-MACVLAN-Networking-Scripted.drv-0/vde2.ctl': Directory not empty
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-MACVLAN-Networking-Scripted.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/dxmpr505x3cs1whgaakxqvipfggfip4k-vm-test-run-MACVLAN-Networking-Scripted.drv’ failed with exit code 4
error: build of ‘/nix/store/dxmpr505x3cs1whgaakxqvipfggfip4k-vm-test-run-MACVLAN-Networking-Scripted.drv’ failed
```
