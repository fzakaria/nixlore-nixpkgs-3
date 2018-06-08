From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Fri, 08 Jun 2018 20:35:29 +0000
Message-ID: <41466.c395882812@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-395882812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41466&attempt_id=38d39210-47e2-4b25-b0d0-f6a02898152a)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: running command: sync
machine# [   33.377054] dhcpcd[778]: eth0: Router Advertisement from fe80::2
machine# [   33.378207] dhcpcd[778]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine: exit status 0
test script finished in 35.25s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3qa06d9wzqiip12msi247skf1vh0zq1p-vm-test-run-haproxy
```
