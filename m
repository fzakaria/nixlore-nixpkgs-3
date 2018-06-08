From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 16:51:13 +0000
Message-ID: <41094.c395820842@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395820842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=71c10af7-1068-4bd6-943c-8f96e3e16295)

Attempted: xidlehook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7
shrinking /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7
shrinking /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7/bin/xidlehook
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7/bin
patching script interpreter paths in /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7
checking for references to /build in /nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7...
warning: working around a Linux kernel bug by creating a hole of 1826816 bytes in ‘/nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7/bin/xidlehook’
/nix/store/yg1aimcv9s5ark96kfpyifswj4kmgzqi-xidlehook-0.4.7
```
