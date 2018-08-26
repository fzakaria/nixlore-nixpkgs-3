From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Sun, 26 Aug 2018 22:33:30 +0000
Message-ID: <45154.c416077718@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-416077718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=15c93a2d-5857-4e8b-9a88-10f141df9d55)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 281.93s
cleaning up
killing client2 (pid 652)
killing server (pid 754)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rz2wx1nyd3w9zc09k1faz9lmkzzxlsvw-vm-test-run-nfs
```
