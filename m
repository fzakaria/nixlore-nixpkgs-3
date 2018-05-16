From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sedutil: init at 1.15.1 and corresponding nixos module
Date: Wed, 16 May 2018 05:21:26 +0000
Message-ID: <40581.c389397702@nixpkgs.nixlore.dev>
In-Reply-To: <40581@nixpkgs.nixlore.dev>
References: <40581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40581#issuecomment-389397702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40581&attempt_id=6a1dd5ff-772c-4489-ac47-3ecea560e9f0)

Attempted: sedutil

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6s8dfyliidj9rb9gx728xb738nphfg48-libtool-2.4.6/bin
checking for references to /build in /nix/store/6s8dfyliidj9rb9gx728xb738nphfg48-libtool-2.4.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/hizqf1panb68fkhpb6ixrzdzfcqqmf3g-libtool-2.4.6-lib
shrinking /nix/store/hizqf1panb68fkhpb6ixrzdzfcqqmf3g-libtool-2.4.6-lib/lib/libltdl.so.7.3.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hizqf1panb68fkhpb6ixrzdzfcqqmf3g-libtool-2.4.6-lib/lib
checking for references to /build in /nix/store/hizqf1panb68fkhpb6ixrzdzfcqqmf3g-libtool-2.4.6-lib...
building '/nix/store/9wnhng7lx8x0gb2rlwzvf44k2a2gsvks-hook.drv'...
/nix/store/czbb03w33j3gw7fi4a97cvccfpr2j8md-sedutil-1.15.1
```
