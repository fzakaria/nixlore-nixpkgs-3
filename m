From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Tue, 17 Apr 2018 02:33:44 +0000
Message-ID: <38837.c381812166@nixpkgs.nixlore.dev>
In-Reply-To: <38837@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#issuecomment-381812166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38837&attempt_id=b2409448-0733-4bb5-a394-89d4674e6fe8)

Attempted: tests.docker-tools, tests.docker-tools-overlay

Partial log (click to expand)
```
syncing
docker: running command: sync
docker: exit status 0
test script finished in 360.90s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/4cn0rvkmw0jp4k180xbpbd06x793w5y9-vm-test-run-docker-tools
/nix/store/fq45vnlznbdfagw41ba61vmnfry8rks1-vm-test-run-docker-tools-overlay
```
