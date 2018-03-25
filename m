From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 14:06:10 +0000
Message-ID: <36452.c375973081@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375973081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=bb56be1f-dbf4-4c43-8a12-5cf08598280a)

Attempted: tests.pgmanage

Partial log (click to expand)
```
one: waiting for unit ‘default.target’
one: running command: systemctl --no-pager show "default.target"
one: waiting for the VM to finish booting
error: the VM quit before connecting
the VM quit before connecting
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
killing one (pid 593)
builder for '/nix/store/sgj1pgjsh0w4nc85x3zsvizpvw601k0n-vm-test-run-pgmanage.drv' failed with exit code 255
[31;1merror:[0m build of '/nix/store/sgj1pgjsh0w4nc85x3zsvizpvw601k0n-vm-test-run-pgmanage.drv' failed
```
