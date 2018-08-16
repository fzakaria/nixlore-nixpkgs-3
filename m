From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Don't explicitly mknod /dev/vda*
Date: Thu, 16 Aug 2018 12:43:55 +0000
Message-ID: <44938.c413532574@nixpkgs.nixlore.dev>
In-Reply-To: <44938@nixpkgs.nixlore.dev>
References: <44938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44938#issuecomment-413532574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44938&attempt_id=7536e2f2-1f15-415d-aec9-41935093c95d)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [   19.568308] systemd-shutdown[1]: All loop devices detached.
machine# [   19.572632] systemd-shutdown[1]: Detaching DM devices.
machine# [   19.596746] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 20.39s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/s1rs7fcmvwphskrgk348fzyva136brpa-vm-test-run-simple
```
