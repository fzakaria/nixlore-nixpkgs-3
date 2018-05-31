From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 31 May 2018 03:58:25 +0000
Message-ID: <41285.c393394195@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393394195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41285&attempt_id=94d69a23-c48d-4529-a4c5-e55ae7514502)

Attempted: tests.nfs3, tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 275.08s
cleaning up
killing client2 (pid 649)
killing server (pid 749)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
[31;1merror:[0m build of '/nix/store/9gvqqhc5l65i55flgjy4f9fzdg9a2rkm-vm-test-run-nfs.drv' failed
```
