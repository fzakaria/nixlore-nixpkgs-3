From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Wed, 31 Oct 2018 14:35:31 +0000
Message-ID: <48771.c434710806@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-434710806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48771&attempt_id=96142089-8a5d-4a54-83af-bd09cdea426b)

Attempted: tests.containers-imperative, tests.containers-tmpfs

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 94.18s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/m7qs9avpnqyb63l6zgrjc54xxybgdmhj-vm-test-run-containers-imperative
/nix/store/s81397i1zg3y2r2f9cd95ra258s98gqh-vm-test-run-containers-tmpfs
```
