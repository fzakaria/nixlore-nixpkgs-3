From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Wed, 07 Feb 2018 22:18:51 +0000
Message-ID: <33679.c363930294@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-363930294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33679&attempt_id=61723aed-af36-44d9-9038-a55bc0b795ef)

Partial log (click to expand)
```
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 16.10s
cleaning up
killing client (pid 593)
killing server (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-deluge.drv-0/vde1.ctl': Directory not empty
/nix/store/1svqdm95rsxh6q3fk562233rrnzkn4kv-vm-test-run-deluge
```
