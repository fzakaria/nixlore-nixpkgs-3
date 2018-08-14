From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfsUnstable: 2018-05-22 -> 2018-08-13
Date: Tue, 14 Aug 2018 12:28:48 +0000
Message-ID: <45012.c412854842@nixpkgs.nixlore.dev>
In-Reply-To: <45012@nixpkgs.nixlore.dev>
References: <45012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45012#issuecomment-412854842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45012&attempt_id=bb3dd3e2-84d9-4671-9f35-a5b1c187d20d)

Attempted: tests.installer.zfsroot

Partial log (click to expand)
```
machine: exit status 1
machine: output:
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/1pw4whz5635dx281xbn9759v6f2x5r2f-vm-test-run-installer-zfs-root.drv' failed with exit code 255
error: build of '/nix/store/1pw4whz5635dx281xbn9759v6f2x5r2f-vm-test-run-installer-zfs-root.drv' failed
```
