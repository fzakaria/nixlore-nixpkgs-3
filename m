From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add simple dockerTools test
Date: Wed, 14 Feb 2018 05:25:59 +0000
Message-ID: <34952.c365500143@nixpkgs.nixlore.dev>
In-Reply-To: <34952@nixpkgs.nixlore.dev>
References: <34952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34952#issuecomment-365500143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34952&attempt_id=2bdcc203-a7ca-4e92-bccf-8b51be457a86)

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 31.55s
cleaning up
killing docker (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8yaf6l493q91z3j27adyrab110hmv9ia-vm-test-run-docker-tools
```
