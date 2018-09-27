From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.8.0 -> 2.8.1
Date: Thu, 27 Sep 2018 17:25:26 +0000
Message-ID: <47422.c425175565@nixpkgs.nixlore.dev>
In-Reply-To: <47422@nixpkgs.nixlore.dev>
References: <47422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47422#issuecomment-425175565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47422&attempt_id=7e47931c-97cb-41b8-b69a-e378d9623fcd)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 12.19s
cleaning up
killing machine (pid 601)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kyspkb2fwf9wnf8xq92n0sqk3wyp8nrz-vm-test-run-udisks2
```
