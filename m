From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/networking: fix routes and virtual tests
Date: Sun, 26 Aug 2018 12:38:08 +0000
Message-ID: <45649.c416036105@nixpkgs.nixlore.dev>
In-Reply-To: <45649@nixpkgs.nixlore.dev>
References: <45649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45649#issuecomment-416036105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45649&attempt_id=732539dc-aae9-47ef-936f-70506c163220)

Attempted: tests.networking.networkd.virtual

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 21.35s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b0dg7p4qkwccm6p5mqw7621cs21j2f65-vm-test-run-Virtual-Networking-Networkd
```
