From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: disable ocr tests
Date: Sun, 28 Oct 2018 20:09:52 +0000
Message-ID: <49357.c433737179@nixpkgs.nixlore.dev>
In-Reply-To: <49357@nixpkgs.nixlore.dev>
References: <49357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49357#issuecomment-433737179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49357&attempt_id=9d81d57a-ba3f-4e9a-86e0-d36be68785fb)

Attempted: tests.plasma5

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 93.17s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fj1ml2cz4rzwbsmd287p54p2nq9nah4i-vm-test-run-plasma5
```
