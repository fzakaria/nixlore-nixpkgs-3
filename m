From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix imperative containers
Date: Mon, 08 Oct 2018 20:38:37 +0000
Message-ID: <47917.c427971341@nixpkgs.nixlore.dev>
In-Reply-To: <47917@nixpkgs.nixlore.dev>
References: <47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47917#issuecomment-427971341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47917&attempt_id=d85f2a95-d593-494e-943b-80fb780264e4)

Attempted: tests.containers-imperative

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 52.81s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/d243gwdmx9sqdds1gxx9w52q8fm1511j-vm-test-run-containers-imperative
```
