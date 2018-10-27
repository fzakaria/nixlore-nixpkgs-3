From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Sat, 27 Oct 2018 03:19:50 +0000
Message-ID: <48901.c433586523@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-433586523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48901&attempt_id=6365412c-a79f-4d4f-966b-015d3c570e96)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp1: running command: sync
smtp1: exit status 0
test script finished in 39.45s
cleaning up
killing client (pid 597)
killing smtp2 (pid 609)
killing smtp1 (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7mykdn5rm7ymhgfmlrrlxvb52bpy02ag-vm-test-run-opensmtpd
```
