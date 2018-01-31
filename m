From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Wed, 31 Jan 2018 16:20:28 +0000
Message-ID: <34331.r92985392@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#pullrequestreview-92985392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34331)

Partial log (click to expand)
```
2 out of 2 tests succeeded
server_lazy# [   36.931141] systemd[981]: Reached target Shutdown.
test script finished in 38.92s
cleaning up
killing client (pid 627)
killing server_lazy (pid 638)
killing server (pid 651)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/z4b81hf2svad6h4i5fkyqh2mnxzbhhz9-vm-test-run-openssh
```
