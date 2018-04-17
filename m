From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Tue, 17 Apr 2018 07:34:22 +0000
Message-ID: <39045.c381879609@nixpkgs.nixlore.dev>
In-Reply-To: <39045@nixpkgs.nixlore.dev>
References: <39045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045#issuecomment-381879609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39045&attempt_id=b7878f4f-65d5-4704-a949-a027a3fd2879)

Attempted: gnupatch

Partial log (click to expand)
```
make[2]: Leaving directory '/build/patch-2.7.6'
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6
shrinking /nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6/bin
checking for references to /build in /nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6...
/nix/store/h3wkr3m94hk8rxz20igsp71vm8qlpjm8-patch-2.7.6
```
