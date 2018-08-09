From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: make package configurable
Date: Thu, 09 Aug 2018 23:37:21 +0000
Message-ID: <44848.c411930922@nixpkgs.nixlore.dev>
In-Reply-To: <44848@nixpkgs.nixlore.dev>
References: <44848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44848#issuecomment-411930922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44848&attempt_id=89f8a43b-d23c-48b4-96f4-1f5e03882d72)

Attempted: tests.vault

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 7.73s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jpfnq9bz6ycwqs4iaq1wfhxy46czacx2-vm-test-run-vault
```
