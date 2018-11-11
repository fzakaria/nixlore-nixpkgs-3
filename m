From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix meta.tests system
Date: Sun, 11 Nov 2018 14:46:36 +0000
Message-ID: <50233.c437675897@nixpkgs.nixlore.dev>
In-Reply-To: <50233@nixpkgs.nixlore.dev>
References: <50233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-437675897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50233&attempt_id=9d6f1d3c-552c-4cbe-97c3-0ea9545cee19)

Attempted: opensmtpd.tests

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
test script finished in 41.94s
cleaning up
killing smtp1 (pid 597)
killing smtp2 (pid 609)
killing client (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/k46cncv2yvkk1r1lifwkjs9pyxv7qj3h-vm-test-run-opensmtpd
```
