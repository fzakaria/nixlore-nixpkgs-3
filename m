From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 18:51:17 +0000
Message-ID: <36927.c373943791@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373943791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36927&attempt_id=5c2bae09-76bb-41e4-8ab4-99084864e7f2)

Attempted: tests.borgbackup

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
3 out of 3 tests succeeded
test script finished in 77.32s
cleaning up
killing client (pid 627)
killing server (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/laazyfzqdaqd83x8p70cx10r2vp7jqxf-vm-test-run-borgbackup
```
