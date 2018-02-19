From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: labels part 2
Date: Mon, 19 Feb 2018 14:54:28 +0000
Message-ID: <34795.c366716258@nixpkgs.nixlore.dev>
In-Reply-To: <34795@nixpkgs.nixlore.dev>
References: <34795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34795#issuecomment-366716258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34795&attempt_id=b1b9af17-f06a-45a8-9cce-5e6a47377d08)

Partial log (click to expand)
```
machine# [    3.835701] systemd-shutdown[1]: All loop devices detached.
machine# [    3.837057] systemd-shutdown[1]: Detaching DM devices.
machine# [    3.839572] ACPI: Preparing to enter system sleep state S5
machine# [    3.840294] reboot: Power down
collecting coverage data
syncing
test script finished in 1196.96s
cleaning up
vde_switch: EOF on stdin, cleaning up and exiting
/nix/store/klnpqifp3ms4m8wavv6vn4yysv45vcnp-vm-test-run-installer-simple
```
