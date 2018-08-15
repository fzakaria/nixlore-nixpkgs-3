From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix working guest-shutdown
Date: Wed, 15 Aug 2018 09:06:03 +0000
Message-ID: <44836.c413138689@nixpkgs.nixlore.dev>
In-Reply-To: <44836@nixpkgs.nixlore.dev>
References: <44836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44836#issuecomment-413138689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44836&attempt_id=d16dce0e-210b-46fc-9faa-20bef9c96f06)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [   23.878767] systemd-shutdown[1]: All loop devices detached.
machine# [   23.883354] systemd-shutdown[1]: Detaching DM devices.
machine# [   23.913106] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 24.80s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/xsr1ybnli1k8s73yvwpq8jqi7j3kf9i9-vm-test-run-simple
```
