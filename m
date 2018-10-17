From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add python3 to buildInputs
Date: Wed, 17 Oct 2018 14:16:19 +0000
Message-ID: <48611.c430646222@nixpkgs.nixlore.dev>
In-Reply-To: <48611@nixpkgs.nixlore.dev>
References: <48611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48611#issuecomment-430646222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48611&attempt_id=d8ae6a06-b48b-45dd-bdcb-3ec790fa510b)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 671.33s
cleaning up
killing client2 (pid 654)
killing server (pid 775)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dabg18di138m9k8lrb8y692yij0ccqag-vm-test-run-nfs
```
