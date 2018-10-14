From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/prometheus-exporters: add tests for new Tor exporter
Date: Sun, 14 Oct 2018 04:32:16 +0000
Message-ID: <48336.c429595806@nixpkgs.nixlore.dev>
In-Reply-To: <48336@nixpkgs.nixlore.dev>
References: <48336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48336#issuecomment-429595806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48336&attempt_id=096556d3-1237-4572-88bf-8541348ed848)

Attempted: tests.prometheus-exporters

Partial log (click to expand)
```
varnish# [   26.443343] ACPI: Preparing to enter system sleep state S5
varnish# [   26.446107] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
13 out of 13 tests succeeded
test script finished in 310.48s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/izv5dijwwihd4z97c4q25dk3g2i96p3b-vm-test-run-prometheus-exporters
```
