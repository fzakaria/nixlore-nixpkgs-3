From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.7 -> 2.8.0
Date: Fri, 24 Aug 2018 10:54:54 +0000
Message-ID: <45533.c415725217@nixpkgs.nixlore.dev>
In-Reply-To: <45533@nixpkgs.nixlore.dev>
References: <45533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45533#issuecomment-415725217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45533&attempt_id=a1e2d5ed-7fea-4c09-a453-d454ee0d64c2)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 13.05s
cleaning up
killing machine (pid 598)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/v8cky4zqbrmkjac64i7dbissjiphfmbr-vm-test-run-udisks2
```
