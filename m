From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/opensmtpd: prevent non-deterministic failure
Date: Wed, 05 Sep 2018 06:43:34 +0000
Message-ID: <46071.c418617263@nixpkgs.nixlore.dev>
In-Reply-To: <46071@nixpkgs.nixlore.dev>
References: <46071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46071#issuecomment-418617263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46071&attempt_id=e8fbd2b6-019c-48d3-9d89-9fe75dd921b8)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp1: running command: sync
smtp1: exit status 0
test script finished in 24.99s
cleaning up
killing client (pid 631)
killing smtp2 (pid 643)
killing smtp1 (pid 656)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mvl7mksprwi16nmn319vhgqxdz2v84h6-vm-test-run-opensmtpd
```
