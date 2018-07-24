From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "meson: 0.46.1 -> 0.47.0"
Date: Tue, 24 Jul 2018 01:48:50 +0000
Message-ID: <44040.c407253788@nixpkgs.nixlore.dev>
In-Reply-To: <44040@nixpkgs.nixlore.dev>
References: <44040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44040#issuecomment-407253788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44040&attempt_id=82840a7f-dfa1-4180-abb6-90c90ae25e29)

Attempted: tests.systemd

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 48.70s
cleaning up
killing machine (pid 624)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3mvyfz2zg6h21dilp3vy2mbi1c23128w-vm-test-run-systemd
```
