From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add custom options
Date: Sun, 28 Oct 2018 22:40:40 +0000
Message-ID: <48875.c433748924@nixpkgs.nixlore.dev>
In-Reply-To: <48875@nixpkgs.nixlore.dev>
References: <48875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48875#issuecomment-433748924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48875&attempt_id=2bb1e254-4259-4f3b-8deb-224717b6eed8)

Attempted: tests.nginx

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 12.07s
cleaning up
killing webserver (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xqi22bvarzm6lrk115483nfhhhhhyi15-vm-test-run-nginx
```
