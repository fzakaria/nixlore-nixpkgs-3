From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Tue, 15 May 2018 12:02:38 +0000
Message-ID: <40522.c389142066@nixpkgs.nixlore.dev>
In-Reply-To: <40522@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#issuecomment-389142066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40522&attempt_id=a0d14eff-393c-44b3-863e-bb3d308cfca0)

Attempted: tests.nexus

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 331.46s
cleaning up
killing server (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3z1k0jsfmypbwnq06phlg6c4d3yrjml5-vm-test-run-nexus
```
