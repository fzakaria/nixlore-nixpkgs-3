From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.30.2 -> 0.31.0
Date: Tue, 25 Sep 2018 22:02:48 +0000
Message-ID: <47319.c424516964@nixpkgs.nixlore.dev>
In-Reply-To: <47319@nixpkgs.nixlore.dev>
References: <47319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47319#issuecomment-424516964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47319&attempt_id=68d3021f-6854-43f4-9f75-6568fbb4f550)

Attempted: tests.cadvisor

Partial log (click to expand)
```
influxdb: exit status 0
machine: running command: sync
machine: exit status 0
test script finished in 13.78s
cleaning up
killing influxdb (pid 600)
killing machine (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qc1z4wjf41asl0gxjmih2v2bfcb86hbc-vm-test-run-cadvisor
```
