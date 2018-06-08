From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:48:56 +0000
Message-ID: <41465.c395900465@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-395900465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=d4407f51-6aa8-465e-8ab0-0470642fcf8f)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 34.18s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/j9gy0py714w8bbqw4xniz146z2l5afc5-vm-test-run-haproxy
```
