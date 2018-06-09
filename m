From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: added simple set/get test
Date: Sat, 09 Jun 2018 00:12:57 +0000
Message-ID: <41731.c395923534@nixpkgs.nixlore.dev>
In-Reply-To: <41731@nixpkgs.nixlore.dev>
References: <41731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41731#issuecomment-395923534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41731&attempt_id=ec4d9cd2-9e43-4056-9b70-0058f62142ff)

Attempted: tests.memcached

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 19.86s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3a58zab3aqgxl3w0ybqa4ssl1gbrln3j-vm-test-run-memcached
```
