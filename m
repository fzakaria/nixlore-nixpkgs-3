From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 22:11:26 +0000
Message-ID: <46989.c423350758@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423350758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=7c3431d3-3669-41cb-b143-ca7935189576)

Attempted: tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 713.45s
cleaning up
killing client2 (pid 671)
killing server (pid 881)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/408xqpazbc748s4d2sq8aykrn8v8138h-vm-test-run-nfs
```
