From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 01:10:02 +0000
Message-ID: <36927.c373964909@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373964909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36927&attempt_id=293f3106-7aab-4f29-a016-a7a9c8cbeb33)

Attempted: tests.borgbackup

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
3 out of 3 tests succeeded
test script finished in 72.05s
cleaning up
killing client (pid 593)
killing server (pid 603)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/n15haxbnwjlrlnm0309yz84ax6g2g2fk-vm-test-run-borgbackup
```
