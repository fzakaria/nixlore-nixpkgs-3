From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.7.2 -> 0.8.0
Date: Thu, 08 Nov 2018 18:59:04 +0000
Message-ID: <49929.c437116133@nixpkgs.nixlore.dev>
In-Reply-To: <49929@nixpkgs.nixlore.dev>
References: <49929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49929#issuecomment-437116133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49929&attempt_id=0dc8d8eb-f059-4778-a1d0-ba806b2ae38e)

Attempted: tests.snapper

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 8.63s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vz3gqpaiwq5sxxqbk1l888nm0h786hyr-vm-test-run-snapper
```
