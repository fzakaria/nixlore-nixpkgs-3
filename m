From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.1.14 -> 7.2.2
Date: Wed, 07 Feb 2018 22:52:14 +0000
Message-ID: <34705.c363938794@nixpkgs.nixlore.dev>
In-Reply-To: <34705@nixpkgs.nixlore.dev>
References: <34705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34705#issuecomment-363938794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34705&attempt_id=cfbb74a4-9465-4e93-bbd7-828d26d03380)

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 27.45s
cleaning up
killing web (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/64p8qlislc55jpp03pkb81k6kg7q2np6-vm-test-run-wordpress
```
