From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Wed, 07 Feb 2018 22:12:45 +0000
Message-ID: <33679.c363928706@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-363928706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33679&attempt_id=c60deffd-c14e-4f85-890d-56e6712e1762)

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 32.42s
cleaning up
killing server (pid 627)
killing client (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jwy6z6r0118140qk2f85sn9g22mkjrqp-vm-test-run-deluge
```
