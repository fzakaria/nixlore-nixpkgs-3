From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot module: test dovecot's LDA
Date: Sat, 21 Apr 2018 18:41:53 +0000
Message-ID: <38816.c383319457@nixpkgs.nixlore.dev>
In-Reply-To: <38816@nixpkgs.nixlore.dev>
References: <38816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38816#issuecomment-383319457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38816&attempt_id=abf9d512-6e33-4b09-84ef-825cff33fffb)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 10.64s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
