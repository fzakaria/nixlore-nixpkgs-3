From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Sat, 04 Aug 2018 07:55:43 +0000
Message-ID: <44431.c410432008@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431#issuecomment-410432008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44431&attempt_id=a72ab871-6092-4f97-9d6f-c556e9e6d119)

Attempted: tests.nginx

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 18.53s
cleaning up
killing webserver (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/a7iv6ggl3rp96rjyzx64z31va24iwfbn-vm-test-run-nginx
```
