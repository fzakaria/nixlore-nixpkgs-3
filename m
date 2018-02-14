From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Wed, 14 Feb 2018 05:39:09 +0000
Message-ID: <34939.c365501921@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-365501921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34939&attempt_id=c2920b9e-6b95-4d1b-9cde-f1092db54201)

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 15.52s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-docker-tools.drv-0/vde1.ctl': Directory not empty
/nix/store/majn1mnidiwjpj3fsg6dxcq1hka3bp77-vm-test-run-docker-tools
```
