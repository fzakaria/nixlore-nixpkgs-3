From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rdma-core: add module for soft RoCE and test
Date: Fri, 09 Feb 2018 16:36:47 +0000
Message-ID: <34607.c364486171@nixpkgs.nixlore.dev>
In-Reply-To: <34607@nixpkgs.nixlore.dev>
References: <34607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34607#issuecomment-364486171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34607&attempt_id=79289422-958b-4692-9763-d091bbfc8a3f)

Partial log (click to expand)
```
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 31.88s
cleaning up
killing client (pid 611)
killing server (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-rxe.drv-0/vde1.ctl': Directory not empty
/nix/store/mmjv7rnkqgl4dmas6yw54bhz1kvpnvam-vm-test-run-rxe
```
