From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix imperative containers
Date: Mon, 08 Oct 2018 20:40:05 +0000
Message-ID: <47917.c427971758@nixpkgs.nixlore.dev>
In-Reply-To: <47917@nixpkgs.nixlore.dev>
References: <47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47917#issuecomment-427971758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47917&attempt_id=c814d79f-ef78-42d9-806d-e68ef955a8fa)

Attempted: tests.containers-imperative

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 528.76s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nhz9ngn8ipfk351ad68ag7wh94darikp-vm-test-run-containers-imperative
```
