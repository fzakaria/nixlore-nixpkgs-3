From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: init at 1.1
Date: Tue, 03 Apr 2018 15:33:57 +0000
Message-ID: <38395.c378293256@nixpkgs.nixlore.dev>
In-Reply-To: <38395@nixpkgs.nixlore.dev>
References: <38395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38395#issuecomment-378293256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38395&attempt_id=b63a6dbf-85c5-496f-af13-b1a0101836cc)

Attempted: pdd

Partial log (click to expand)
```
rm -f pdd.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1
gzipping man pages under /nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1/bin
patching script interpreter paths in /nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1
/nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-pdd-1.1.drv-0 in /nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1...
wrapping `/nix/store/la2850aibmbqnxrpk4k6b4g42jhq7xkp-pdd-1.1/bin/pdd'...
```
