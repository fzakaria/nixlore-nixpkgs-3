From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: use getaddrinfo() on Linux
Date: Sun, 05 Aug 2018 15:03:08 +0000
Message-ID: <44489.c410526092@nixpkgs.nixlore.dev>
In-Reply-To: <44489@nixpkgs.nixlore.dev>
References: <44489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44489#issuecomment-410526092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44489&attempt_id=8503ed98-242c-42f3-a2cf-dd52c03ccea9)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 6.92s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3h7f9lbdfp7z66y21n4kil0af45g34nx-vm-test-run-haproxy
```
