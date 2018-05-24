From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fixes extraCommands for mkRootLayer.
Date: Thu, 24 May 2018 18:51:06 +0000
Message-ID: <40947.c391821159@nixpkgs.nixlore.dev>
In-Reply-To: <40947@nixpkgs.nixlore.dev>
References: <40947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40947#issuecomment-391821159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40947&attempt_id=5896ea92-9c9f-44dd-b24e-735f38677c79)

Attempted: tests.docker-tools

Partial log (click to expand)
```
syncing
docker: running command: sync
docker# [   85.824394] dhcpcd[773]: docker0: carrier lost
docker: exit status 0
test script finished in 86.93s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kwhzsf8y4xsjc3vj48wq3vs7zs0sw327-vm-test-run-docker-tools
```
