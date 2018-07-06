From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Fri, 06 Jul 2018 02:18:23 +0000
Message-ID: <42537.c402905509@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-402905509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42537&attempt_id=889e165d-5e71-410a-830e-d17d637d9f43)

Attempted: tests.transmission

Partial log (click to expand)
```
machine: exit status 1
machine: output:
error: command `/nix/store/i0dzl38z9q2xn113p1c4kq2knqkzmx71-transmission-2.94/bin/transmission-remote -a https://cdimage.debian.org/debian-cd/current/amd64/bt-cd/debian-9.4.0-amd64-netinst.iso.torrent' did not succeed (exit code 1)
command `/nix/store/i0dzl38z9q2xn113p1c4kq2knqkzmx71-transmission-2.94/bin/transmission-remote -a https://cdimage.debian.org/debian-cd/current/amd64/bt-cd/debian-9.4.0-amd64-netinst.iso.torrent' did not succeed (exit code 1)
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/v8c0pphgzjmgvs0xarz0adrlywwjnxai-vm-test-run-transmission.drv' failed with exit code 255
error: build of '/nix/store/v8c0pphgzjmgvs0xarz0adrlywwjnxai-vm-test-run-transmission.drv' failed
```
