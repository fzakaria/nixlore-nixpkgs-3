From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Wed, 14 Feb 2018 22:27:45 +0000
Message-ID: <34985.c365765979@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#issuecomment-365765979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34985&attempt_id=8178ae47-abd6-4ad3-b854-c896c23c2c76)

Partial log (click to expand)
```
syncing
webserver: running command: sync
webserver# [    8.165974] dhcpcd[781]: eth0: soliciting an IPv6 router
webserver: exit status 0
test script finished in 9.13s
cleaning up
killing webserver (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-nginx.drv-0/vde1.ctl': Directory not empty
/nix/store/rgn11hzfg47r61lgx1l63fs5d272r3z5-vm-test-run-nginx
```
