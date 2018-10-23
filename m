From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 21:45:07 +0000
Message-ID: <48915.c432432225@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432432225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=8738e127-cef5-4a34-a4a7-25b854641d65)

Attempted: tests.rxe

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 66.68s
cleaning up
killing server (pid 597)
killing client (pid 620)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zqs41wkl3dnjppy2n3ph8i8xvb4fm39p-vm-test-run-rxe
```
