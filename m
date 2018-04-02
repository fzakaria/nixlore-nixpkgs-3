From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:54:20 +0000
Message-ID: <38351.c378025455@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378025455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=e6afbcb0-b09f-40a0-89b3-13a889e1cd34)

Attempted: tests.openssh

Partial log (click to expand)
```
server: exit status 0
2 out of 2 tests succeeded
test script finished in 33.84s
cleaning up
killing client (pid 627)
killing server_lazy (pid 639)
killing server (pid 651)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l6k79aisr26a5m0img5mcw4ys9qy78pc-vm-test-run-openssh
```
