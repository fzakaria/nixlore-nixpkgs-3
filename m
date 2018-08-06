From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-registry: Revert "[bot]: remove unreferenced code"
Date: Mon, 06 Aug 2018 11:20:51 +0000
Message-ID: <44546.c410675880@nixpkgs.nixlore.dev>
In-Reply-To: <44546@nixpkgs.nixlore.dev>
References: <44546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44546#issuecomment-410675880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44546&attempt_id=57a451d5-a97b-4b79-8962-3543008f0c12)

Attempted: tests.docker-registry

Partial log (click to expand)
```
registry: running command: sync
registry: exit status 0
test script finished in 26.30s
cleaning up
killing client1 (pid 600)
killing client2 (pid 637)
killing registry (pid 619)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/n4jf8q465dc2w42f7v986qzgf5n9xkhb-vm-test-run-docker-registry
```
