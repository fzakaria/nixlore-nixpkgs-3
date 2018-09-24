From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Mon, 24 Sep 2018 21:12:11 +0000
Message-ID: <47296.c424126697@nixpkgs.nixlore.dev>
In-Reply-To: <47296@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#issuecomment-424126697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47296&attempt_id=9011e2f2-af8f-40e1-895c-2182d2120b9f)

Attempted: tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 361.22s
cleaning up
killing server (pid 759)
killing client2 (pid 652)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9ykyipsa1nkxcw1cjrdc73d9y5fhh960-vm-test-run-nfs
```
