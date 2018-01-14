From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: fix RCE via dns rebinding attach
Date: Sun, 14 Jan 2018 23:35:22 +0000
Message-ID: <33874.r88698683@nixpkgs.nixlore.dev>
In-Reply-To: <33874@nixpkgs.nixlore.dev>
References: <33874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33874#pullrequestreview-88698683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
killing client2 (pid 144)
killing tracker (pid 155)
killing client1 (pid 165)
killing router (pid 177)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-bittorrent.drv-0/vde1.ctl': Directory not empty
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-bittorrent.drv-0/vde2.ctl': Directory not empty
builder for ‘/nix/store/f3bv7k4advq51x4zpi168gx53za13mw2-vm-test-run-bittorrent.drv’ failed with exit code 4
error: build of ‘/nix/store/f3bv7k4advq51x4zpi168gx53za13mw2-vm-test-run-bittorrent.drv’ failed
```
