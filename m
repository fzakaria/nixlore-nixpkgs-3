From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Mon, 13 Aug 2018 20:41:08 +0000
Message-ID: <44347.c412656585@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-412656585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44347&attempt_id=3788acca-e138-468d-a9cd-8e44182173d0)

Attempted: tests.networking.scripted.vlan

Partial log (click to expand)
```
client2# [  247.095852] systemd-vconsole-setup[605]: Fonts will not be copied to remaining consoles
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing client2 (pid 600)
killing client1 (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/vp55w09szpcx1y67fgl7kdbjsnm60i30-vm-test-run-vlan-Networking-Scripted.drv' failed with exit code 4
error: build of '/nix/store/vp55w09szpcx1y67fgl7kdbjsnm60i30-vm-test-run-vlan-Networking-Scripted.drv' failed
```
