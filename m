From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: update
Date: Wed, 11 Apr 2018 23:42:16 +0000
Message-ID: <37932.c380629192@nixpkgs.nixlore.dev>
In-Reply-To: <37932@nixpkgs.nixlore.dev>
References: <37932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37932#issuecomment-380629192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37932&attempt_id=ca1a271e-658b-4995-abb0-c08a31d9f2c9)

Attempted: girara

Partial log (click to expand)
```
Project name: girara
Native C compiler: /nix/store/8b0gj3bmcy5bh1zcnhn0146199b3m5kb-clang-wrapper-5.0.1/bin/cc (clang 5.0.1 "clang version 5.0.1 (tags/RELEASE_501/final)")
Build machine cpu family: x86_64
Build machine cpu: x86_64

meson.build:33:0: ERROR: C library 'libm' not found

A full log can be found at /private/tmp/nix-build-girara-0.2.9.drv-0/girara-0.2.9/build/meson-logs/meson-log.txt
builder for '/nix/store/2ba6p4bqzd0aki78q1fjb8zajjyq5x3l-girara-0.2.9.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/2ba6p4bqzd0aki78q1fjb8zajjyq5x3l-girara-0.2.9.drv' failed
```
