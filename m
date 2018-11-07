From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.4.0p1 -> 6.4.0p2
Date: Wed, 07 Nov 2018 09:14:46 +0000
Message-ID: <49846.c436556408@nixpkgs.nixlore.dev>
In-Reply-To: <49846@nixpkgs.nixlore.dev>
References: <49846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49846#issuecomment-436556408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49846&attempt_id=f4ce2819-40c4-4e50-bac7-8ba52c133f40)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
test script finished in 473.72s
cleaning up
killing smtp2 (pid 631)
killing smtp1 (pid 643)
killing client (pid 656)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xbzgbxsm575gbgihs6m7i081dkri5jb8-vm-test-run-opensmtpd
```
