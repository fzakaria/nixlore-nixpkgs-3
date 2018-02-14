From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Wed, 14 Feb 2018 22:28:10 +0000
Message-ID: <34985.c365766079@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#issuecomment-365766079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34985&attempt_id=cbae835b-61a7-431d-9b63-5f76f5fa2315)

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 17.67s
cleaning up
killing webserver (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fmv3v3gjzli3zacza0dyg0i9jrgk34z9-vm-test-run-nginx
```
