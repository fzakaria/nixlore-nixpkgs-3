From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hadoop: add hadoop module (hdfs, yarn)
Date: Fri, 29 Jun 2018 14:35:45 +0000
Message-ID: <41381.c401373479@nixpkgs.nixlore.dev>
In-Reply-To: <41381@nixpkgs.nixlore.dev>
References: <41381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41381#issuecomment-401373479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41381&attempt_id=4b8889f0-5d5d-4bb3-a97f-d6d61ef9da1a)

Attempted: tests.hadoop.yarn, tests.hadoop.hdfs

Partial log (click to expand)
```
namenode: exit status 1
error: action timed out after -1 seconds at /nix/store/h0snxsanpvr5qcf91f3a6wfs31rcrcmy-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 3263.
action timed out after -1 seconds at /nix/store/h0snxsanpvr5qcf91f3a6wfs31rcrcmy-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 3263.
cleaning up
killing datanode (pid 636)
killing namenode (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/782rqmafq438yibkilidb79g4649dwhg-vm-test-run-unnamed.drv' failed with exit code 255
error: build of '/nix/store/782rqmafq438yibkilidb79g4649dwhg-vm-test-run-unnamed.drv' failed
```
