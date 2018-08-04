From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Sat, 04 Aug 2018 16:30:54 +0000
Message-ID: <44392.c410461205@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410461205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44392&attempt_id=4b029868-687f-485c-bb97-af45ea5140cb)

Attempted: tests.graphite

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 21.90s
cleaning up
killing one (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/yx61z1w03kj23j3sb8z00xxwrjj0r749-vm-test-run-graphite
```
