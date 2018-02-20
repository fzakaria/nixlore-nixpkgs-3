From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 20 -> 20.1
Date: Tue, 20 Feb 2018 20:33:37 +0000
Message-ID: <35239.c367109883@nixpkgs.nixlore.dev>
In-Reply-To: <35239@nixpkgs.nixlore.dev>
References: <35239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35239#issuecomment-367109883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35239&attempt_id=de6ce17d-93d6-4c2f-9605-751dcf3e6be9)

Partial log (click to expand)
```
bob: running command: sync
bob: exit status 0
test script finished in 29.56s
cleaning up
killing carol (pid 593)
killing alice (pid 604)
killing bob (pid 615)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wrfmqm40cii36d9qqiiwgy56a3qvibbf-vm-test-run-cjdns
```
