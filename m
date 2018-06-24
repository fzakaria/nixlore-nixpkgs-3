From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: 10.1.1 -> 10.3.0
Date: Sun, 24 Jun 2018 13:55:37 +0000
Message-ID: <42422.c399758484@nixpkgs.nixlore.dev>
In-Reply-To: <42422@nixpkgs.nixlore.dev>
References: <42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42422#issuecomment-399758484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42422&attempt_id=cac2f56b-2b5b-4f33-b9a5-51f4f577e9f4)

Attempted: tests.pgmanage

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 13.47s
cleaning up
killing one (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lvgqk359m5qmxah6kxbilz2z2vg72iln-vm-test-run-pgmanage
```
