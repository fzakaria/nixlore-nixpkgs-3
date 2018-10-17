From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add python3 to buildInputs
Date: Wed, 17 Oct 2018 14:24:09 +0000
Message-ID: <48611.c430649262@nixpkgs.nixlore.dev>
In-Reply-To: <48611@nixpkgs.nixlore.dev>
References: <48611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48611#issuecomment-430649262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48611&attempt_id=3d1b1cd7-8cf5-406c-bb0f-7db8dd6b460c)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 1017.86s
cleaning up
killing server (pid 702)
killing client2 (pid 630)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/91n5byx91xph1i1jszqxngbq6hrkvxi4-vm-test-run-nfs
```
