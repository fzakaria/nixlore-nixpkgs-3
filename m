From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan-swanctl: adapt options to strongswan-5.7.1
Date: Fri, 26 Oct 2018 23:13:56 +0000
Message-ID: <49197.c433566859@nixpkgs.nixlore.dev>
In-Reply-To: <49197@nixpkgs.nixlore.dev>
References: <49197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49197#issuecomment-433566859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49197&attempt_id=328a904b-4977-44c7-8479-852b18aa9995)

Attempted: tests.strongswan-swanctl

Partial log (click to expand)
```
test script finished in 46.16s
cleaning up
killing carol (pid 598)
killing alice (pid 610)
killing moon (pid 622)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde0.ctl': Directory not empty
/nix/store/fbdzaif5kfjv3i36vpmbb2hv1nx1ql9v-vm-test-run-strongswan-swanctl
```
