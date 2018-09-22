From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release.nix: run test for pgjwt
Date: Sat, 22 Sep 2018 18:40:41 +0000
Message-ID: <47181.c423764662@nixpkgs.nixlore.dev>
In-Reply-To: <47181@nixpkgs.nixlore.dev>
References: <47181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47181#issuecomment-423764662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47181&attempt_id=af22acf8-ac7e-45e4-81d3-276726229a2e)

Attempted: tests.pgjwt

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 46.95s
cleaning up
killing master (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/s5qx2k0fj187l87bnj1qhvllgmllllpc-vm-test-run-pgjwt
```
