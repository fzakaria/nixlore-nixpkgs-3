From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos mysql: make start-up more robust
Date: Thu, 24 May 2018 14:40:45 +0000
Message-ID: <41010.c391739727@nixpkgs.nixlore.dev>
In-Reply-To: <41010@nixpkgs.nixlore.dev>
References: <41010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41010#issuecomment-391739727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41010&attempt_id=a1b484f0-1004-4b35-b8d0-ad4719377487)

Attempted: tests.mysql

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 18.77s
cleaning up
killing master (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/90j65h6lvn2vp8qwhx0f3x3l6vswcfys-vm-test-run-mysql
```
