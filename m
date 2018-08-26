From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Sun, 26 Aug 2018 22:35:32 +0000
Message-ID: <45154.c416077833@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-416077833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=6e6958bd-ec03-4a81-b13b-2c9b3ee92159)

Attempted: tests.nfs3

Partial log (click to expand)
```
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing server (pid 600)
killing client2 (pid 614)
killing client1 (pid 626)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/68i8bxvznp9ayl9dg0jzp2n1z5ic5459-vm-test-run-nfs.drv' failed with exit code 4
error: build of '/nix/store/68i8bxvznp9ayl9dg0jzp2n1z5ic5459-vm-test-run-nfs.drv' failed
```
