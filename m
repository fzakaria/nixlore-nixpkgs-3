From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-registry: Revert "[bot]: remove unreferenced code"
Date: Mon, 06 Aug 2018 13:23:54 +0000
Message-ID: <44546.c410706368@nixpkgs.nixlore.dev>
In-Reply-To: <44546@nixpkgs.nixlore.dev>
References: <44546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44546#issuecomment-410706368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44546&attempt_id=8ff34deb-1c5f-4b47-96d4-9fec28dc76e2)

Attempted: tests.docker-registry

Partial log (click to expand)
```
client2: running command: sync
client2: exit status 0
test script finished in 238.06s
cleaning up
killing registry (pid 655)
killing client1 (pid 631)
killing client2 (pid 674)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/75y3x7skkjmrvbglghq3cpam2wv0n0qz-vm-test-run-docker-registry
```
