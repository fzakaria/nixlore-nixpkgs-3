From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.7.9 -> 4.7.10
Date: Sun, 21 Oct 2018 22:25:50 +0000
Message-ID: <48787.c431709607@nixpkgs.nixlore.dev>
In-Reply-To: <48787@nixpkgs.nixlore.dev>
References: <48787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48787#issuecomment-431709607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48787&attempt_id=140f95c3-72c4-43f4-ad4e-50ae602070fe)

Attempted: tests.samba

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 44.98s
cleaning up
killing server (pid 597)
killing client (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8640363j2cnvb9808jf8l3gcaz8nij5m-vm-test-run-samba
```
