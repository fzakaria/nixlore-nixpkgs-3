From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 17.{09,11} -> 17.12
Date: Tue, 02 Jan 2018 13:16:45 +0000
Message-ID: <33329.r86137034@nixpkgs.nixlore.dev>
In-Reply-To: <33329@nixpkgs.nixlore.dev>
References: <33329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33329#pullrequestreview-86137034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
docker: exit status 1
docker: output: 
error: command `[ $(docker version | grep 17.12.0-ce | wc -l) = "2" ]' did not succeed (exit code 1)
command `[ $(docker version | grep 17.12.0-ce | wc -l) = "2" ]' did not succeed (exit code 1)
cleaning up
killing docker (pid 173)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-docker.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/wr1lh400s7gimwkicka6mcp9al8cyl0i-vm-test-run-docker.drv’ failed with exit code 255
error: build of ‘/nix/store/wr1lh400s7gimwkicka6mcp9al8cyl0i-vm-test-run-docker.drv’ failed
```
