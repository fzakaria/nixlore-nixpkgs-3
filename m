From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/prometheus-exporters: add tests for new Tor exporter
Date: Sun, 14 Oct 2018 04:47:08 +0000
Message-ID: <48336.c429596375@nixpkgs.nixlore.dev>
In-Reply-To: <48336@nixpkgs.nixlore.dev>
References: <48336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48336#issuecomment-429596375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48336&attempt_id=924faee4-429f-4839-94af-b2339b988c97)

Attempted: tests.prometheus-exporters

Partial log (click to expand)
```
varnish# [   28.530566] systemd-shutdown[1]: Detaching DM devices.
varnish# [   28.541256] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
13 out of 13 tests succeeded
test script finished in 364.48s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/3ghcdnwqaxk0fmi3jcisahnmd38axcxp-vm-test-run-prometheus-exporters
```
