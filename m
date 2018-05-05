From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Sat, 05 May 2018 00:55:11 +0000
Message-ID: <39938.c386767569@nixpkgs.nixlore.dev>
In-Reply-To: <39938@nixpkgs.nixlore.dev>
References: <39938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39938#issuecomment-386767569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39938&attempt_id=9cc83ca3-5ef4-4342-a60f-72b0e9435105)

Attempted: tests.switchTest

Partial log (click to expand)
```
syncing
machine: running command: sync
machine# [   15.626505] systemd[1]: Started Extra networking commands..
machine: exit status 0
test script finished in 17.91s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9phr85c7hlwni8fxz5ywf8vxgjmm82z0-vm-test-run-switch-test
```
