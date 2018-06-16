From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libressl
Date: Sat, 16 Jun 2018 02:46:20 +0000
Message-ID: <42081.c397781243@nixpkgs.nixlore.dev>
In-Reply-To: <42081@nixpkgs.nixlore.dev>
References: <42081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42081#issuecomment-397781243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42081&attempt_id=bd3de9ef-972a-4f44-abda-bcad64a77a49)

Attempted: tests.buildbot, tests.hibernate, tests.statsd

Partial log (click to expand)
```
machine# [   36.677244] systemd-logind[547]: Watching system buttons on /dev/input/event2 (Power Button)
machine# [   36.682719] systemd-logind[547]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine# [   36.701904] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine: exit status 0
test script finished in 38.35s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
error: build of '/nix/store/lq8d7f0s6f734hvgp43v3ykc7g167glv-vm-test-run-buildbot.drv' failed
```
