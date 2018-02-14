From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add simple dockerTools test
Date: Wed, 14 Feb 2018 05:24:15 +0000
Message-ID: <34952.c365499920@nixpkgs.nixlore.dev>
In-Reply-To: <34952@nixpkgs.nixlore.dev>
References: <34952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34952#issuecomment-365499920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34952&attempt_id=822cf019-090c-4532-815b-e50fe42c16f0)

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 18.37s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/miv9mxarahplpa2pg7c9i5b8vaiw345h-vm-test-run-docker-tools
```
