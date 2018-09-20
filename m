From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ferm: disable dhcpcd
Date: Thu, 20 Sep 2018 23:33:45 +0000
Message-ID: <47077.c423367093@nixpkgs.nixlore.dev>
In-Reply-To: <47077@nixpkgs.nixlore.dev>
References: <47077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47077#issuecomment-423367093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47077&attempt_id=18adc5ab-7a75-40e2-b3d5-3476e46562a0)

Attempted: tests.ferm

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
2 out of 2 tests succeeded
test script finished in 23.57s
cleaning up
killing client (pid 631)
killing server (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2ssrx6jjdx8n1cgabpncnlm36ddf6m85-vm-test-run-ferm
```
