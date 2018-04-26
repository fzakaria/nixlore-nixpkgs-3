From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: 2.11.1 -> 2.12.0
Date: Thu, 26 Apr 2018 19:10:59 +0000
Message-ID: <39513.c384757631@nixpkgs.nixlore.dev>
In-Reply-To: <39513@nixpkgs.nixlore.dev>
References: <39513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39513#issuecomment-384757631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39513&attempt_id=b2698f5d-791d-4049-a716-f7d687d1de0f)

Attempted: qemu

Partial log (click to expand)
```
./configure: line 4384: can't create config-temp/qemu-conf.c: Permission denied
./configure: line 4394: can't create config.log: Permission denied
./configure: line 4394: can't create config.log: Permission denied
./configure: line 4394: can't create config.log: Permission denied
./configure: line 4394: can't create config.log: Permission denied

ERROR: libm check failed

builder for '/nix/store/3ljdasnlymf1zl44mzcip2dfy9dv2dfd-qemu-2.12.0.drv' failed with exit code 1
error: build of '/nix/store/3ljdasnlymf1zl44mzcip2dfy9dv2dfd-qemu-2.12.0.drv' failed
```
