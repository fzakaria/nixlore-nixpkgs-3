From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix working guest-shutdown
Date: Wed, 15 Aug 2018 08:15:59 +0000
Message-ID: <44836.c413126892@nixpkgs.nixlore.dev>
In-Reply-To: <44836@nixpkgs.nixlore.dev>
References: <44836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44836#issuecomment-413126892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44836&attempt_id=6e69084e-d295-4781-8529-1e3f8a46752f)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [    6.262847] systemd-shutdown[1]: Detaching DM devices.
machine# [    6.265983] ACPI: Preparing to enter system sleep state S5
machine# [    6.266756] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 7.19s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/x3n49rh6ghzsfd4w1ymdz32ajm3yx1h9-vm-test-run-simple
```
