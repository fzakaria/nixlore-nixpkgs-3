From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:13:43 +0000
Message-ID: <51091.c441860298@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441860298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=502d8231-5830-4f4c-a05b-e572571c72fd)

Attempted: nixosTests.elk

The following builds were skipped because they don't evaluate on x86_64-linux: nixosTests.owncload

Partial log (click to expand)
```
syncing
one: running command: sync
one: exit status 0
test script finished in 92.22s
cleaning up
killing one (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/d555zaavlm0623d8lprf6r19kqfh6v83-vm-test-run-ELK-5
/nix/store/xpnyxdxikd6gxavxafif8ykij33zv1z8-vm-test-run-ELK-6
```
