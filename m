From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan-swanctl: adapt options to strongswan-5.6.3
Date: Mon, 25 Jun 2018 12:59:03 +0000
Message-ID: <42518.c399942818@nixpkgs.nixlore.dev>
In-Reply-To: <42518@nixpkgs.nixlore.dev>
References: <42518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42518#issuecomment-399942818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42518&attempt_id=deb48692-d8da-4b16-b3a5-30ddd4f6f007)

Attempted: tests.strongswan-swanctl

Partial log (click to expand)
```
test script finished in 32.77s
cleaning up
killing alice (pid 628)
killing carol (pid 641)
killing moon (pid 654)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde0.ctl': Directory not emptyCould not remove ctl dir '/build/vde1.ctl': Directory not empty

/nix/store/gmxgjxnh0m95r9igprwwhj5j84ldpcjp-vm-test-run-strongswan-swanctl
```
