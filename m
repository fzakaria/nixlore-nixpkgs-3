From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 07:18:48 +0000
Message-ID: <40967.c391245796@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391245796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=93ea7f67-5d8a-44b3-9e90-d46dd161197d)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on aarch64-linux: tests.ssh-keys

Partial log (click to expand)
```
test script finished in 33.87s
cleaning up
killing server (pid 627)
killing client (pid 640)
killing server_lazy (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/208979whv5zyif19xlbq6hiv30jw2674-vm-test-run-nix-ssh-serve
/nix/store/nz2zhjjhf4p4pxx77fh24vxlw5hwh9b4-vm-test-run-openssh
/nix/store/aw0f66ljjs8yv66w4yvni88288k77654-vm-test-run-initrd-network-ssh
```
