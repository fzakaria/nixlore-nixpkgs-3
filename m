From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 14:26:23 +0000
Message-ID: <36452.c375974445@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375974445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=0085fdbd-0257-41b0-a5e8-194fcc5472cb)

Attempted: tests.pgmanage

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 31.04s
cleaning up
killing one (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ksq2b3ai3cp3gfxlwczq1vyf2y66hiji-vm-test-run-pgmanage
```
