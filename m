From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan-swanctl: adapt options to strongswan-5.6.3
Date: Mon, 25 Jun 2018 13:01:35 +0000
Message-ID: <42518.c399943574@nixpkgs.nixlore.dev>
In-Reply-To: <42518@nixpkgs.nixlore.dev>
References: <42518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42518#issuecomment-399943574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42518&attempt_id=685634b0-c4f0-47be-8915-6b973ac61181)

Attempted: tests.strongswan-swanctl

Partial log (click to expand)
```
test script finished in 29.71s
cleaning up
killing alice (pid 594)
killing carol (pid 606)
killing moon (pid 618)
vde_switch: EOF on stdin, cleaning up and exitingvde_switch:
EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/build/vde0.ctl': Directory not empty
/nix/store/fabqa1152k6xmaj3cg3bjic6m1fw8fqm-vm-test-run-strongswan-swanctl
```
