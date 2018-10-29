From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImageWithNixDb: simplifications and switch to closure info
Date: Mon, 29 Oct 2018 17:53:29 +0000
Message-ID: <49414.c434012768@nixpkgs.nixlore.dev>
In-Reply-To: <49414@nixpkgs.nixlore.dev>
References: <49414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49414#issuecomment-434012768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49414&attempt_id=fd5e6627-d179-4f68-a85e-f710a51c64b0)

Attempted: tests.docker-tools

Partial log (click to expand)
```
syncing
docker: running command: sync
docker# [   90.731468] dhcpcd[764]: veth628c80a: removing interface
docker: exit status 0
test script finished in 92.21s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8pwfayhwizmspxiiqiq55r3ww37a72ry-vm-test-run-docker-tools
```
