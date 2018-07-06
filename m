From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Fri, 06 Jul 2018 14:10:54 +0000
Message-ID: <42781.c403045788@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-403045788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42781&attempt_id=8892a364-f4fa-456a-8d7f-99f21f25357d)

Attempted: tests.docker-tools

Partial log (click to expand)
```
docker: exit status 125
docker: output:
error: command `docker run --rm bash bash --version' did not succeed (exit code 125)
command `docker run --rm bash bash --version' did not succeed (exit code 125)
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/053v805qmah6p6027awrc4yg0n489dzl-vm-test-run-docker-tools.drv' failed with exit code 255
error: build of '/nix/store/053v805qmah6p6027awrc4yg0n489dzl-vm-test-run-docker-tools.drv' failed
```
