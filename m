From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quagga service: fix service and re-enable test
Date: Tue, 03 Apr 2018 17:37:11 +0000
Message-ID: <37786.c378334143@nixpkgs.nixlore.dev>
In-Reply-To: <37786@nixpkgs.nixlore.dev>
References: <37786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37786#issuecomment-378334143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37786&attempt_id=e4589fb0-29a4-43aa-b142-57f6cf2bdfe6)

Attempted: tests.quagga

Partial log (click to expand)
```
killing router2 (pid 606)
killing client (pid 617)
killing server (pid 628)
vde_switch: vde_switch: vde_switch: EOF on stdin, cleaning up and exitingEOF on stdin, cleaning up and exitingEOF on stdin, cleaning up and exiting


vde_switch: vde_switch: vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not emptyCould not remove ctl dir '/build/vde2.ctl': Directory not empty

Could not remove ctl dir '/build/vde3.ctl': Directory not empty
/nix/store/8im2bvli71d91gqb3f3lr40i3q1dy9w6-vm-test-run-quagga
```
