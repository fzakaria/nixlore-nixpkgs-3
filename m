From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: allow overriding the package
Date: Mon, 18 Jun 2018 07:03:45 +0000
Message-ID: <41909.c397960275@nixpkgs.nixlore.dev>
In-Reply-To: <41909@nixpkgs.nixlore.dev>
References: <41909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41909#issuecomment-397960275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41909&attempt_id=27b5a9c9-da0c-41a8-ba0c-e703c4f8c4d6)

Attempted: tests.nexus

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 323.88s
cleaning up
killing server (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kkzglfmzp9pav6bqvrqpkj6w5nccrnk9-vm-test-run-nexus
```
