From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.4 -> 7.6.6
Date: Sat, 21 Apr 2018 03:01:59 +0000
Message-ID: <39292.c383262987@nixpkgs.nixlore.dev>
In-Reply-To: <39292@nixpkgs.nixlore.dev>
References: <39292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39292#issuecomment-383262987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39292&attempt_id=66331a21-b832-49d4-985f-693d4e6b9125)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sa5wcsqlhnisz3agclr19hya120215qq-boehm-gc-7.6.6-dev
patching script interpreter paths in /nix/store/sa5wcsqlhnisz3agclr19hya120215qq-boehm-gc-7.6.6-dev
checking for references to /build in /nix/store/sa5wcsqlhnisz3agclr19hya120215qq-boehm-gc-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hzj3xinjn5wji2631mswrx0p0147i73f-boehm-gc-7.6.6-doc
patching script interpreter paths in /nix/store/hzj3xinjn5wji2631mswrx0p0147i73f-boehm-gc-7.6.6-doc
checking for references to /build in /nix/store/hzj3xinjn5wji2631mswrx0p0147i73f-boehm-gc-7.6.6-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/skd8rjgi8d90lcdal85f1rp6h94ssgbq-boehm-gc-7.6.6-debug
patching script interpreter paths in /nix/store/skd8rjgi8d90lcdal85f1rp6h94ssgbq-boehm-gc-7.6.6-debug
checking for references to /build in /nix/store/skd8rjgi8d90lcdal85f1rp6h94ssgbq-boehm-gc-7.6.6-debug...
/nix/store/9096i4jx4bvn9jkvdry5i0p8j4d7iby6-boehm-gc-7.6.6
```
