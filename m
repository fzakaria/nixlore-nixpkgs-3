From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan-swanctl: adapt options to strongswan-5.7.1
Date: Fri, 26 Oct 2018 23:04:09 +0000
Message-ID: <49197.c433565481@nixpkgs.nixlore.dev>
In-Reply-To: <49197@nixpkgs.nixlore.dev>
References: <49197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49197#issuecomment-433565481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49197&attempt_id=33c13751-ad54-4f8a-950b-4a31b0ce25c5)

Attempted: tests.strongswan-swanctl

Partial log (click to expand)
```
test script finished in 179.21s
cleaning up
killing alice (pid 632)
killing moon (pid 644)
killing carol (pid 657)
vde_switch: vde_switch: EOF on stdin, cleaning up and exiting
EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde0.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zmxqaqbbwwj00ki6kkc3jd8l7jmc56f9-vm-test-run-strongswan-swanctl
```
