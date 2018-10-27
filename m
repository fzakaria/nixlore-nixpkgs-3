From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sat, 27 Oct 2018 09:57:30 +0000
Message-ID: <49228.c433607209@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433607209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49228&attempt_id=a4d2eae2-dd33-44c1-aa54-699b7a082a79)

Attempted: tests.rss2email

Partial log (click to expand)
```
server: running command: systemctl --no-pager show "rss2email"
server: exit status 0
error: unit ‘rss2email’ is inactive and there are no pending jobs
unit ‘rss2email’ is inactive and there are no pending jobs
cleaning up
killing server (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/kypkz206qi0lgq24x95aavbjbdqmikk1-vm-test-run-opensmtpd.drv' failed with exit code 255
error: build of '/nix/store/kypkz206qi0lgq24x95aavbjbdqmikk1-vm-test-run-opensmtpd.drv' failed
```
