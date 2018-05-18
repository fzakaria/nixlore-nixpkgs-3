From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cjdns: fix service for i686
Date: Fri, 18 May 2018 20:59:20 +0000
Message-ID: <40740.c390330729@nixpkgs.nixlore.dev>
In-Reply-To: <40740@nixpkgs.nixlore.dev>
References: <40740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40740#issuecomment-390330729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40740&attempt_id=8198d6c4-57bc-4f2f-b49d-efd75612795b)

Attempted: tests.cjdns

Partial log (click to expand)
```
bob: running command: sync
bob: exit status 0
test script finished in 37.79s
cleaning up
killing carol (pid 627)
killing alice (pid 640)
killing bob (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cx13x39ivbapx8119hw6q99fcl4qiz7a-vm-test-run-cjdns
```
