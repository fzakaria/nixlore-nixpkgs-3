From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 13:51:57 +0000
Message-ID: <49228.c433707076@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433707076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49228&attempt_id=3febbb0c-62bc-493c-aa42-df8d590dc2b3)

Attempted: tests.rss2email

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 185.39s
cleaning up
killing server (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/d8izh96fa61d5qysdx2bqqh0zkg5fgg5-vm-test-run-opensmtpd
```
