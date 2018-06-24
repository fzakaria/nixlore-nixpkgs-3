From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: 10.1.1 -> 10.3.0
Date: Sun, 24 Jun 2018 14:50:16 +0000
Message-ID: <42422.c399762164@nixpkgs.nixlore.dev>
In-Reply-To: <42422@nixpkgs.nixlore.dev>
References: <42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42422#issuecomment-399762164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42422&attempt_id=6fd1aa16-fe76-4c72-a87c-c483736aa549)

Attempted: tests.pgmanage

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 36.51s
cleaning up
killing one (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2x97skwl1a1kfj2cz33m3a9bbkfxbc6s-vm-test-run-pgmanage
```
