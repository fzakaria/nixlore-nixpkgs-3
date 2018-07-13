From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Fri, 13 Jul 2018 18:59:35 +0000
Message-ID: <43486.c404923672@nixpkgs.nixlore.dev>
In-Reply-To: <43486@nixpkgs.nixlore.dev>
References: <43486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43486#issuecomment-404923672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43486&attempt_id=132fa8ae-a68b-4f87-944c-f2880c65eda1)

Attempted: tests.nfs3, tests.nfs4

Partial log (click to expand)
```
error: action timed out after -1 seconds at /nix/store/im4p6a56231lrcd2c6x1s863n6gg8cir-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 1292.
action timed out after -1 seconds at /nix/store/im4p6a56231lrcd2c6x1s863n6gg8cir-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 1292.
cleaning up
killing client1 (pid 718)
killing client2 (pid 662)
killing server (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/cv6lg4f7m8yan6cllcp81yjis88rgmdc-vm-test-run-nfs.drv' failed with exit code 255
error: build of '/nix/store/73f4s1ibg80607gdqyz5phsv621l1qgi-vm-test-run-nfs.drv', '/nix/store/cv6lg4f7m8yan6cllcp81yjis88rgmdc-vm-test-run-nfs.drv' failed
```
