From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme: Fix test
Date: Thu, 08 Mar 2018 22:25:01 +0000
Message-ID: <36571.c371645723@nixpkgs.nixlore.dev>
In-Reply-To: <36571@nixpkgs.nixlore.dev>
References: <36571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36571#issuecomment-371645723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36571&attempt_id=5ca8408c-81b2-419d-b695-639ca36fec48)

Partial log (click to expand)
```
webserver: running command: sync
webserver: exit status 0
test script finished in 429.15s
cleaning up
killing client (pid 628)
killing letsencrypt (pid 593)
killing webserver (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qnh67mmvqkh5ccja688ykgb84l66iar0-vm-test-run-acme
```
