From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unixtools: link instead of copying"
Date: Tue, 17 Jul 2018 21:11:41 +0000
Message-ID: <43683.c405729438@nixpkgs.nixlore.dev>
In-Reply-To: <43683@nixpkgs.nixlore.dev>
References: <43683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43683#issuecomment-405729438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43683&attempt_id=1b0af466-4bc2-49de-99b2-df08d10cb4d8)

Attempted: tests.bind

Partial log (click to expand)
```
machine: running command: sync
machine# [   17.825141] dhcpcd[755]: eth0: Router Advertisement from fe80::2
machine# [   17.830336] dhcpcd[755]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine: exit status 0
test script finished in 18.79s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zg6l781f7dgkx7wmfvyhjx6ifdy8sf6a-vm-test-run-bind
```
