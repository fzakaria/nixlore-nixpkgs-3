From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 17 Feb 2018 08:29:20 +0000
Message-ID: <22637.c366426304@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-366426304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.22637&attempt_id=3631e1f5-5b46-44d4-a248-f30ebd1791ec)

Partial log (click to expand)
```
carol: running command: sync
carol: exit status 0
test script finished in 45.20s
cleaning up
killing alice (pid 627)
killing bob (pid 639)
killing carol (pid 651)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xfp8hxy5z7pjv05kqrp0rck0m0cmhi0g-vm-test-run-cjdns
```
