From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.3
Date: Wed, 29 Aug 2018 13:24:42 +0000
Message-ID: <45746.c416951932@nixpkgs.nixlore.dev>
In-Reply-To: <45746@nixpkgs.nixlore.dev>
References: <45746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45746#issuecomment-416951932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45746&attempt_id=2b9acec8-ad93-4e0d-92f9-df63661892cb)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 26.35s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/v6ljz24prpxmvw400dbp0m9xx8266igr-vm-test-run-grafana
```
