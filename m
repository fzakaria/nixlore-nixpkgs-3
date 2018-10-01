From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Use nix instead of nixUnstable
Date: Mon, 01 Oct 2018 07:59:17 +0000
Message-ID: <47582.c425820422@nixpkgs.nixlore.dev>
In-Reply-To: <47582@nixpkgs.nixlore.dev>
References: <47582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47582#issuecomment-425820422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47582&attempt_id=43703d01-f746-41e8-bfaf-46d84d306cb7)

Attempted: tests.docker-tools

Partial log (click to expand)
```
syncing
docker: running command: sync
docker# [  104.622666] dhcpcd[792]: veth762dfe1: removing interface
docker: exit status 0
test script finished in 106.16s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wx27r2pcrmw7gchxlsj1c2nnj1d59x7h-vm-test-run-docker-tools
```
