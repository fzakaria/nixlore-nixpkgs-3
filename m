From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:35:12 +0000
Message-ID: <50342.c438543621@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438543621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50342&attempt_id=78d1f8cd-dc2f-4916-a71c-305499d7925d)

Attempted: nixosTests.opensmtpd

Partial log (click to expand)
```
smtp2: running command: sync
smtp2: exit status 0
test script finished in 35.89s
cleaning up
killing smtp1 (pid 597)
killing client (pid 609)
killing smtp2 (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/j1c7vdfn4ij602lqck7594q94p5adfgh-vm-test-run-opensmtpd
```
