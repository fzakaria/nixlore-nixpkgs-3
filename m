From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.1.6 -> 3.3.1
Date: Mon, 26 Feb 2018 23:41:41 +0000
Message-ID: <35635.c368691548@nixpkgs.nixlore.dev>
In-Reply-To: <35635@nixpkgs.nixlore.dev>
References: <35635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35635#issuecomment-368691548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35635&attempt_id=f37b1e19-d2dd-4735-82e9-547896114b6d)

Partial log (click to expand)
```
syncing
node: running command: sync
node: exit status 0
2 out of 2 tests succeeded
test script finished in 137.75s
cleaning up
killing node (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-etcd.drv-0/vde1.ctl': Directory not empty
/nix/store/1kd4dzdqnjkna0a6vnbspkdq48myb12y-vm-test-run-etcd
```
