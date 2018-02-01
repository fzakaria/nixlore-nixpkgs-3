From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 03:36:36 +0000
Message-ID: <34483.c362148610@nixpkgs.nixlore.dev>
In-Reply-To: <34483@nixpkgs.nixlore.dev>
References: <34483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34483#issuecomment-362148610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34483&attempt_id=none)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 15.84s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-dovecot.drv-0/vde1.ctl': Directory not empty
/nix/store/161326b8hgpsqv4crgz5ya4nqp15ymg3-vm-test-run-dovecot
```
