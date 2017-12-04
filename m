From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: add nixos test
Date: Mon, 04 Dec 2017 12:03:32 +0000
Message-ID: <32304.r80818113@nixpkgs.nixlore.dev>
In-Reply-To: <32304@nixpkgs.nixlore.dev>
References: <32304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32304#pullrequestreview-80818113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.59s
cleaning up
killing machine (pid 149)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-vault.drv-0/vde1.ctl': Directory not empty
/nix/store/z16a2rckdcwgvwihzmb5fcbb7s8f1n63-vm-test-run-vault
```
