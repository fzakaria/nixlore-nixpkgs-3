From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: disable ocr tests
Date: Sun, 28 Oct 2018 21:26:25 +0000
Message-ID: <49357.c433742970@nixpkgs.nixlore.dev>
In-Reply-To: <49357@nixpkgs.nixlore.dev>
References: <49357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49357#issuecomment-433742970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49357&attempt_id=2043ae3a-11b2-4c04-bec3-82ba8bccaa8f)

Attempted: tests.plasma5

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 154.27s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/78z1valmxqpf3r4zibac7fnhgc96da8h-vm-test-run-plasma5
```
