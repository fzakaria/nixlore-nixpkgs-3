From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small nginx tweaks
Date: Mon, 27 Aug 2018 10:35:41 +0000
Message-ID: <45659.c416185724@nixpkgs.nixlore.dev>
In-Reply-To: <45659@nixpkgs.nixlore.dev>
References: <45659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45659#issuecomment-416185724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45659&attempt_id=25b6f41d-2a22-46e0-94a9-f4ec09277c72)

Attempted: tests.nginx

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 21.00s
cleaning up
killing webserver (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0289cmzq7dvqawqlqdicyr7w8dp8pcmv-vm-test-run-nginx
```
