From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Check config syntax validity with `nginx -t` in preStart
Date: Sat, 17 Feb 2018 09:31:47 +0000
Message-ID: <24664.c366429253@nixpkgs.nixlore.dev>
In-Reply-To: <24664@nixpkgs.nixlore.dev>
References: <24664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24664#issuecomment-366429253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.24664&attempt_id=63e72038-3517-4935-b8d2-649d9fe7bd29)

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 17.88s
cleaning up
killing webserver (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fr2l4vynh8gm24a850l3iwfnf5hcfnbk-vm-test-run-nginx
```
