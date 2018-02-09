From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rdma-core: add module for soft RoCE and test
Date: Fri, 09 Feb 2018 16:41:47 +0000
Message-ID: <34607.c364487641@nixpkgs.nixlore.dev>
In-Reply-To: <34607@nixpkgs.nixlore.dev>
References: <34607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34607#issuecomment-364487641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34607&attempt_id=b510afe3-481a-46d5-a2e7-d9fdb91ca82f)

Partial log (click to expand)
```
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 52.68s
cleaning up
killing client (pid 645)
killing server (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q5jjaba4a62nqhg3d0gjskbg3931jnpz-vm-test-run-rxe
```
