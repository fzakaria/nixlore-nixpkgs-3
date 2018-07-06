From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.examples: explicitly set image tag to fix docker-tools tests
Date: Fri, 06 Jul 2018 14:49:53 +0000
Message-ID: <43119.c403056676@nixpkgs.nixlore.dev>
In-Reply-To: <43119@nixpkgs.nixlore.dev>
References: <43119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43119#issuecomment-403056676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43119&attempt_id=60e6a1da-4938-47ac-8a51-fc8c124f20e3)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 223.28s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b6jx093zkc269ji95bccfbnhrms15gr4-vm-test-run-docker-tools
```
