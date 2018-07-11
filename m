From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.6 -> 2.7.7
Date: Wed, 11 Jul 2018 06:31:47 +0000
Message-ID: <43320.c404060024@nixpkgs.nixlore.dev>
In-Reply-To: <43320@nixpkgs.nixlore.dev>
References: <43320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43320#issuecomment-404060024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43320&attempt_id=45293a85-d26d-4738-b8ab-fe13ac617cca)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.82s
cleaning up
killing machine (pid 628)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/856g14900mxxskail5adb8ly22k2ms2v-vm-test-run-udisks2
```
