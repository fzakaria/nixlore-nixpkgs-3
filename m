From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] webos: init novacom, novacomd, cmake-modules; add nixos service
Date: Tue, 20 Feb 2018 18:57:06 +0000
Message-ID: <30057.c367081254@nixpkgs.nixlore.dev>
In-Reply-To: <30057@nixpkgs.nixlore.dev>
References: <30057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30057#issuecomment-367081254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30057&attempt_id=86f6906a-35c0-41e9-a971-f29182dcb6b7)

Partial log (click to expand)
```
syncing
machine: running command: sync
machine# [    5.944962] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
machine: exit status 0
test script finished in 6.82s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5a59c0437czfnkr04zvhvhh71niv0zhh-vm-test-run-novacomd
```
