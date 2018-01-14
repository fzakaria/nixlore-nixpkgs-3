From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: fix RCE via dns rebinding attach
Date: Sun, 14 Jan 2018 23:45:31 +0000
Message-ID: <33873.r88699077@nixpkgs.nixlore.dev>
In-Reply-To: <33873@nixpkgs.nixlore.dev>
References: <33873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33873#pullrequestreview-88699077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
killing client2 (pid 594)
killing router (pid 604)
killing client1 (pid 616)
killing tracker (pid 626)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-bittorrent.drv-0/vde1.ctl': Directory not empty
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-bittorrent.drv-0/vde2.ctl': Directory not empty
builder for ‘/nix/store/ynms0fwcpq7c0b3grky7x1pcxmcmls8z-vm-test-run-bittorrent.drv’ failed with exit code 255
error: build of ‘/nix/store/ynms0fwcpq7c0b3grky7x1pcxmcmls8z-vm-test-run-bittorrent.drv’ failed
```
