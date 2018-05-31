From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 31 May 2018 03:31:45 +0000
Message-ID: <41285.c393390612@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393390612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41285&attempt_id=d325d98c-56d2-4bff-80c4-45d518c12f20)

Attempted: tests.nfs3, tests.nfs4

Partial log (click to expand)
```
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing server (pid 593)
killing client1 (pid 652)
killing client2 (pid 664)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/l4n60arr9bby8a3za2i1s1xyk3wiwq2l-vm-test-run-nfs.drv' failed with exit code 255
error: build of '/nix/store/fdyfrsgsc004wagm7shv4kx8i6z1dkmd-vm-test-run-nfs.drv', '/nix/store/l4n60arr9bby8a3za2i1s1xyk3wiwq2l-vm-test-run-nfs.drv' failed
```
