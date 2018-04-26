From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.90 -> 4.91
Date: Thu, 26 Apr 2018 18:15:07 +0000
Message-ID: <39497.c384738747@nixpkgs.nixlore.dev>
In-Reply-To: <39497@nixpkgs.nixlore.dev>
References: <39497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39497#issuecomment-384738747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39497&attempt_id=0ced2f48-574d-446c-b798-c9222f066a8c)

Attempted: tests.ecryptfs

Partial log (click to expand)
```
machine# [   33.657047] systemd[1119]: Received SIGRTMIN+24 from PID 1164 (/nix/store/jy9k).
machine# [   33.658192] systemd[1]: Stopped User Manager for UID 1000.
machine# [   33.659127] systemd[1]: Removed slice User Slice of alice.
machine: exit status 0
test script finished in 37.46s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wx7wwqbvv8v75xr1qs9pgcxz64kw8kfb-vm-test-run-ecryptfs
```
