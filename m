From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Explicitly set datadir in my.cnf
Date: Thu, 15 Nov 2018 01:49:49 +0000
Message-ID: <49838.c438886202@nixpkgs.nixlore.dev>
In-Reply-To: <49838@nixpkgs.nixlore.dev>
References: <49838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49838#issuecomment-438886202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49838&attempt_id=ed75d011-ac2f-4d19-9591-08f79829eb39)

Attempted: nixosTests.mysql

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 15.48s
cleaning up
killing master (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/935v3i2l5xi0a6sgrs4mxhncbzjxwcvc-vm-test-run-mysql
```
