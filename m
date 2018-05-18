From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cjdns: fix service for i686
Date: Fri, 18 May 2018 20:34:20 +0000
Message-ID: <40740.c390324642@nixpkgs.nixlore.dev>
In-Reply-To: <40740@nixpkgs.nixlore.dev>
References: <40740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40740#issuecomment-390324642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40740&attempt_id=b5eb43b3-ad94-4e98-a855-f73d41b2b09c)

Attempted: tests.cjdns

Partial log (click to expand)
```
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing carol (pid 593)
killing alice (pid 605)
killing bob (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ggx488l5k77mimnlwpg4k3kw2fdb1mki-vm-test-run-cjdns.drv' failed with exit code 255
error: build of '/nix/store/ggx488l5k77mimnlwpg4k3kw2fdb1mki-vm-test-run-cjdns.drv' failed
```
