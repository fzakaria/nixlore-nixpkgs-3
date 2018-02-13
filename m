From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 13 Feb 2018 22:10:52 +0000
Message-ID: <33708.c365422482@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365422482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=1b1833e3-7f1a-4335-986a-4a6423698762)

Partial log (click to expand)
```
checking for limits.h ... found
checking for sys/filio.h ... not found
checking for sys/param.h ... found
checking for sys/mount.h ... found
checking for sys/statvfs.h ... found
checking for crypt.h ... found
checking for Linux specific features
./configure: auto/os/linux: line 21: syntax error: support for $((arith)) is disabled
builder for '/nix/store/79mq11kgvav5msl27id1h6xn7zj8h42f-nginx-1.12.2.drv' failed with exit code 2
error: build of '/nix/store/79mq11kgvav5msl27id1h6xn7zj8h42f-nginx-1.12.2.drv' failed
```
