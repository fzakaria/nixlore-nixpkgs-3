From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Mon, 19 Nov 2018 01:31:43 +0000
Message-ID: <50499.c439746189@nixpkgs.nixlore.dev>
In-Reply-To: <50499@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#issuecomment-439746189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50499&attempt_id=e304a7bc-95c0-42e7-ae92-46108097db27)

Attempted: nixosTests.syncthing-relay

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 157.94s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6pqa87qrj0pdd8azfyyn4rbcjkl7zkpb-vm-test-run-syncthing-relay
```
