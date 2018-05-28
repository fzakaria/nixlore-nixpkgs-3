From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Mon, 28 May 2018 11:12:48 +0000
Message-ID: <34886.c392497328@nixpkgs.nixlore.dev>
In-Reply-To: <34886@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#issuecomment-392497328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34886&attempt_id=a34c86fb-0bf6-44ca-87e3-a1b5d92b831d)

Attempted: tests.morty

Partial log (click to expand)
```
mortyProxyWithKey: running command: sync
mortyProxyWithKey# [   17.568988] dhcpcd[765]: eth0: Router Advertisement from fe80::2
mortyProxyWithKey# [   17.577832] dhcpcd[765]: eth0: adding address fec0::5054:ff:fe12:3456/64
mortyProxyWithKey: exit status 0
test script finished in 18.50s
cleaning up
killing mortyProxyWithKey (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3lchhnjr9zyimaj62j3g9whz0shqbzx7-vm-test-run-morty
```
