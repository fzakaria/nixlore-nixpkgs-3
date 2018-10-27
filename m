From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sat, 27 Oct 2018 10:12:53 +0000
Message-ID: <49228.c433608145@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433608145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49228&attempt_id=08f0ea7d-891b-490e-8b62-a2d6591953c0)

Attempted: tests.rss2email

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 14.75s
cleaning up
killing server (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wqya4ypjxnxlq8y0mirbx15l79adc50y-vm-test-run-opensmtpd
```
