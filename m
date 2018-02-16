From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common: Add CFS_BANDWIDTH
Date: Fri, 16 Feb 2018 15:51:56 +0000
Message-ID: <35043.c366273887@nixpkgs.nixlore.dev>
In-Reply-To: <35043@nixpkgs.nixlore.dev>
References: <35043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35043#issuecomment-366273887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35043&attempt_id=91ea3802-e82b-4015-b9d5-5825c9ef662e)

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 15.64s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l4ag3m8v593m16my3xfr1mdm02qbyg18-vm-test-run-kernel-lts
/nix/store/wlmqwgns85ypazds60ywi3vpq21571la-vm-test-run-kernel-latest
```
