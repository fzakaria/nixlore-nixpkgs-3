From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: fix users home directory with isNormalUser
Date: Wed, 24 Oct 2018 23:11:57 +0000
Message-ID: <49064.c432858986@nixpkgs.nixlore.dev>
In-Reply-To: <49064@nixpkgs.nixlore.dev>
References: <49064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49064#issuecomment-432858986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49064&attempt_id=58c1a021-c2b8-4558-a2b9-53c847ab966a)

Attempted: tests.opensmtpd, tests.ecryptfs

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 42.62s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/iwrbdqkmrj0vqc4q50rwd7jxz4gfzb7m-vm-test-run-opensmtpd
/nix/store/g7frj4cpgqpx54m6cpd2lvlzldqs0kca-vm-test-run-ecryptfs
```
