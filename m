From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Tue, 06 Feb 2018 19:30:16 +0000
Message-ID: <34388.c363537706@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#issuecomment-363537706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34388&attempt_id=1e108aa6-7e3d-45bb-8777-b160883ee98d)

Partial log (click to expand)
```
webserver: running command: sync
webserver: exit status 0
test script finished in 105.64s
cleaning up
killing client (pid 612)
killing letsencrypt (pid 593)
killing webserver (pid 623)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-acme.drv-0/vde1.ctl': Directory not empty
/nix/store/7f6jj93lgz7klhdsl6kc2gsqn9cfk4rk-vm-test-run-acme
```
