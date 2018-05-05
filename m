From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Sat, 05 May 2018 00:57:21 +0000
Message-ID: <39938.c386767713@nixpkgs.nixlore.dev>
In-Reply-To: <39938@nixpkgs.nixlore.dev>
References: <39938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39938#issuecomment-386767713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39938&attempt_id=b01bdd70-47f1-4249-9f06-e0c861afc4b0)

Attempted: tests.switchTest

Partial log (click to expand)
```
machine: running command: sync
machine# [   30.963021] systemd[1]: Starting Extra networking commands....
machine# [   30.994879] systemd[1]: Started Extra networking commands..
machine: exit status 0
test script finished in 31.95s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/pkwiyqf76ylw1667b3vyjq3l4dhnz6im-vm-test-run-switch-test
```
