From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Tue, 14 Aug 2018 11:40:43 +0000
Message-ID: <44994.c412843599@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-412843599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44994&attempt_id=0409cf49-3e39-4b3f-aeb3-7e9225092da8)

Attempted: tests.nextcloud

Partial log (click to expand)
```
nextcloud: exit status 1
syncing
nextcloud: running command: sync
nextcloud: exit status 0
test script finished in 59.01s
cleaning up
killing nextcloud (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/x8iwvhc8k8vp2mqwlz8q5dyyd5kvl9kb-vm-test-run-nextcloud
```
