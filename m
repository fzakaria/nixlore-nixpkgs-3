From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Fri, 06 Jul 2018 13:50:45 +0000
Message-ID: <42781.c403040307@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-403040307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42781&attempt_id=a6239c65-d738-486e-b5d9-5b8def5602b9)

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
builder for '/nix/store/8bbqsj6w1wsznx8a59h4vyhca1qdizal-vm-test-run-docker-tools.drv' failed with exit code 255
error: build of '/nix/store/8bbqsj6w1wsznx8a59h4vyhca1qdizal-vm-test-run-docker-tools.drv' failed
```
