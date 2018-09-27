From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.8.0 -> 2.8.1
Date: Thu, 27 Sep 2018 17:46:36 +0000
Message-ID: <47422.c425182706@nixpkgs.nixlore.dev>
In-Reply-To: <47422@nixpkgs.nixlore.dev>
References: <47422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47422#issuecomment-425182706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47422&attempt_id=a0e77ebf-47e0-4874-9f82-3248e9b6d320)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 30.48s
cleaning up
killing machine (pid 632)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dj64rjaywlh3srgk4sbl65mi7y3yai4i-vm-test-run-udisks2
```
