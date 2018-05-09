From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 17.3.9 -> 18.0.3
Date: Wed, 09 May 2018 07:39:30 +0000
Message-ID: <40179.c387650115@nixpkgs.nixlore.dev>
In-Reply-To: <40179@nixpkgs.nixlore.dev>
References: <40179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40179#issuecomment-387650115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40179&attempt_id=7b5e69b7-c8fd-4801-abb2-064f2f3e9839)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 23.54s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jijrdsmwh7vcb8y1wwzfl3fc9fzfwiwp-vm-test-run-slim
```
