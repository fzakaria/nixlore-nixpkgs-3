From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 17:36:10 +0000
Message-ID: <45630.c416055354@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416055354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=f8eed13e-2b00-4e75-82bb-4d2732e8fac3)

Attempted: tests.docker

Partial log (click to expand)
```
docker: exit status 1
syncing
docker: running command: sync
docker: exit status 0
test script finished in 40.61s
cleaning up
killing docker (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/k22vlvkw0hyacnzin0gbqyimadwj8dah-vm-test-run-docker
```
