From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 4.6.3 -> 5.0.0
Date: Thu, 01 Mar 2018 17:00:24 +0000
Message-ID: <36175.c369658825@nixpkgs.nixlore.dev>
In-Reply-To: <36175@nixpkgs.nixlore.dev>
References: <36175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36175#issuecomment-369658825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36175&attempt_id=98df8a09-29b6-4935-9f38-f6d75db44d3c)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 13.62s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-grafana.drv-0/vde1.ctl': Directory not empty
/nix/store/wlbqvl56jjmsk6v3anlch5wfkh3d0blx-vm-test-run-grafana
```
