From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Sat, 24 Feb 2018 18:37:15 +0000
Message-ID: <35241.c368249537@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-368249537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35241&attempt_id=462d88d6-a901-4135-b5f5-8442a03e4cfb)

Partial log (click to expand)
```
test script finished in 48.20s
cleaning up
killing slave2 (pid 623)
killing slave1 (pid 612)
killing master (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-mysql-replication.drv-0/vde1.ctl': Directory not empty
/nix/store/6r9wfb9mzqvm74b2gjwpbwgdr1qyv689-vm-test-run-mysql
/nix/store/4nicb73v7f6cypmmq4kgv383hhg64804-vm-test-run-mysql-backup
/nix/store/586w6fkz4fb983mjl9h1n78qjzid8nx8-vm-test-run-mysql-replication
```
