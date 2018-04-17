From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Tue, 17 Apr 2018 11:17:00 +0000
Message-ID: <39045.c381953501@nixpkgs.nixlore.dev>
In-Reply-To: <39045@nixpkgs.nixlore.dev>
References: <39045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045#issuecomment-381953501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39045&attempt_id=e4afcaab-ced1-4fa3-b321-f52e1c44a51e)

Attempted: gnupatch

Partial log (click to expand)
```
make[2]: Leaving directory '/build/patch-2.7.6'
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6
shrinking /nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6/bin
checking for references to /build in /nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6...
/nix/store/xq01dqf1qll8lm6mh90jchgk9zyywbv0-patch-2.7.6
```
