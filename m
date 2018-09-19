From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hibernate: prevent non-deterministic failure on i686
Date: Wed, 19 Sep 2018 08:37:41 +0000
Message-ID: <46882.c422710664@nixpkgs.nixlore.dev>
In-Reply-To: <46882@nixpkgs.nixlore.dev>
References: <46882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46882#issuecomment-422710664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46882&attempt_id=cdb1ac73-dc2d-4166-9ad0-a602df069037)

Attempted: tests.hibernate

Partial log (click to expand)
```
machine# [   22.043199] nc[772]: test
machine# [   22.046285] systemd-sleep[777]: System resumed.
probe: exit status 0
test script finished in 48.30s
cleaning up
killing machine (pid 674)
killing probe (pid 654)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/37g48z7caiwc1pa7snb8fnippr22wvsi-vm-test-run-hibernate
```
