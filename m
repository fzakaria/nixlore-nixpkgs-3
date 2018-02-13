From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 13 Feb 2018 22:02:45 +0000
Message-ID: <33708.c365420128@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365420128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=b4bd4e73-08b8-4a31-a731-cb227ac814f5)

Partial log (click to expand)
```
webserver# [    8.087609] systemd-shutdown[1]: All filesystems unmounted.
webserver# [    8.090730] ACPI: Preparing to enter system sleep state S5
webserver# [    8.091163] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 9.12s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/2kg2nnbp6cycck2cghbwzcbrqrzcrmqj-vm-test-run-nginx-pagespeed
```
