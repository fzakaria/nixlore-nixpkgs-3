From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: disable ocr tests
Date: Sun, 28 Oct 2018 19:20:43 +0000
Message-ID: <49355.c433733581@nixpkgs.nixlore.dev>
In-Reply-To: <49355@nixpkgs.nixlore.dev>
References: <49355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49355#issuecomment-433733581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49355&attempt_id=a888788e-0b73-48f6-929f-b3c2ea12378b)

Attempted: tests.plasma5

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 174.15s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/abvgk1kzk3xajqwfcljygx3wa978fjz2-vm-test-run-plasma5
```
