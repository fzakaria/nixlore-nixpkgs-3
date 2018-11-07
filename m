From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.4.0p1 -> 6.4.0p2
Date: Wed, 07 Nov 2018 08:21:07 +0000
Message-ID: <49846.c436541707@nixpkgs.nixlore.dev>
In-Reply-To: <49846@nixpkgs.nixlore.dev>
References: <49846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49846#issuecomment-436541707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49846&attempt_id=598136e7-95d4-483f-807f-1560272622f3)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing client (pid 600)
killing smtp2 (pid 612)
killing smtp1 (pid 624)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/fqrgm6lgi4lhacsb83zw64h413wy243n-vm-test-run-opensmtpd.drv' failed with exit code 4
error: build of '/nix/store/fqrgm6lgi4lhacsb83zw64h413wy243n-vm-test-run-opensmtpd.drv' failed
```
