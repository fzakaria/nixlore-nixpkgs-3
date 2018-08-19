From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Sun, 19 Aug 2018 07:05:02 +0000
Message-ID: <45218.c414108391@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-414108391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=dd037bf1-49e8-4100-b011-e1b32539e750)

Attempted: tests.firewall

Partial log (click to expand)
```
walled: exit status 0
attacker: running command: sync
attacker: exit status 0
test script finished in 34.19s
cleaning up
killing walled (pid 631)
killing attacker (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b9bsfhbd6q8wpmdfs6hfli3d393bhylg-vm-test-run-firewall
```
