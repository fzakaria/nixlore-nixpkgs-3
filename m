From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Mon, 29 Oct 2018 10:35:35 +0000
Message-ID: <49379.c433862239@nixpkgs.nixlore.dev>
In-Reply-To: <49379@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#issuecomment-433862239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49379&attempt_id=f77cd495-5a43-4b34-a4a4-a646692c44b5)

Attempted: tests.docker-preloader

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 36.01s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/a175r0302l5l3gb9wwyvppj1a039bk1x-vm-test-run-docker-preloader
```
