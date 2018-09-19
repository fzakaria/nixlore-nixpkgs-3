From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gdk-pixbuf: fix test on i686
Date: Wed, 19 Sep 2018 22:09:56 +0000
Message-ID: <46916.c422975493@nixpkgs.nixlore.dev>
In-Reply-To: <46916@nixpkgs.nixlore.dev>
References: <46916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46916#issuecomment-422975493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46916&attempt_id=633351d4-2488-4546-94dd-f0842f89af52)

Attempted: tests.gdk-pixbuf

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 712.02s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nn4174cwp5ykhykcvbdpaf74jay6nlys-vm-test-run-gdk-pixbuf
```
