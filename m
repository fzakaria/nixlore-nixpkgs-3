From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small nginx tweaks
Date: Mon, 27 Aug 2018 09:51:25 +0000
Message-ID: <45659.c416175690@nixpkgs.nixlore.dev>
In-Reply-To: <45659@nixpkgs.nixlore.dev>
References: <45659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45659#issuecomment-416175690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45659&attempt_id=8630eafc-cfe8-47fc-825a-8c73e062f682)

Attempted: tests.nginx

Partial log (click to expand)
```
webserver: exit status 1
syncing
webserver: running command: sync
webserver: exit status 0
test script finished in 140.68s
cleaning up
killing webserver (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3lp9304pacdgqs6nnlnq75swgx54p2wj-vm-test-run-nginx
```
