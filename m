From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "meson: 0.46.1 -> 0.47.0"
Date: Tue, 24 Jul 2018 03:46:03 +0000
Message-ID: <44040.c407271707@nixpkgs.nixlore.dev>
In-Reply-To: <44040@nixpkgs.nixlore.dev>
References: <44040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44040#issuecomment-407271707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44040&attempt_id=65f463af-167d-47a4-8b77-d08cc18bdd91)

Attempted: tests.systemd

Partial log (click to expand)
```
machine# [   25.815009] display-manager[698]: (II) Module glx: vendor="X.Org Foundation"
machine# [   25.829322] display-manager[698]:   compiled for 1.19.6, module version = 1.0.0
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 73.12s
cleaning up
killing machine (pid 649)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nm3lacblnq4khcr6w8m13wd7qx8d3xh8-vm-test-run-systemd
```
