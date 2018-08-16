From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Thu, 16 Aug 2018 07:51:19 +0000
Message-ID: <45090.c413457812@nixpkgs.nixlore.dev>
In-Reply-To: <45090@nixpkgs.nixlore.dev>
References: <45090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45090#issuecomment-413457812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45090&attempt_id=6cd999aa-0dac-4f9c-8d64-6eabfeeac749)

Attempted: tests.samba

Partial log (click to expand)
```
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 290.10s
cleaning up
killing client (pid 615)
killing server (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9yi243j8l584n05dy1f85hv63wj5slx1-vm-test-run-samba
```
