From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 17 Feb 2018 08:26:25 +0000
Message-ID: <22637.c366426166@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-366426166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.22637&attempt_id=bce1d10e-b820-4640-ab7a-dc3d7197b90b)

Partial log (click to expand)
```
carol: running command: sync
carol: exit status 0
test script finished in 29.01s
cleaning up
killing alice (pid 593)
killing bob (pid 604)
killing carol (pid 615)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/r4d3wv7a5lzy8l6v2f2iniy41f20g26x-vm-test-run-cjdns
```
