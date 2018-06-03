From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.0 -> 0.10.2
Date: Sun, 03 Jun 2018 08:26:47 +0000
Message-ID: <41406.c394145968@nixpkgs.nixlore.dev>
In-Reply-To: <41406@nixpkgs.nixlore.dev>
References: <41406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41406#issuecomment-394145968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41406&attempt_id=599b2367-6a22-4d90-9a66-74eda02a8943)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 73.03s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gvqcpam37gf1pp26bi1ijrj83p7zsg4x-vm-test-run-prosody
```
