From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:59:18 +0000
Message-ID: <41465.c395903201@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-395903201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=3b206eb0-6ea8-47b8-9598-0862c7e47f93)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 20.86s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nm54m3mi3j6n666bql7rasmns04rzipj-vm-test-run-haproxy
```
