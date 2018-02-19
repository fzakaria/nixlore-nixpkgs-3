From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 19 Feb 2018 14:05:41 +0000
Message-ID: <27688.c366702549@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-366702549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27688&attempt_id=7007aa17-d24f-440e-bd1f-4157de2bed3a)

Partial log (click to expand)
```
client2: running command: sync
client2: exit status 0
test script finished in 242.64s
cleaning up
killing server (pid 695)
killing client2 (pid 625)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zw6fr3jfjsrw12bzmsmbawljrpbadm1x-vm-test-run-networking-proxy
/nix/store/br73l3c9j5kjf0h8xj38f7i89zp289cf-vm-test-run-nfs
```
