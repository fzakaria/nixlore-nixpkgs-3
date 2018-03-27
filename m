From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.bignums: make it available for Coq 8.8
Date: Tue, 27 Mar 2018 16:57:51 +0000
Message-ID: <37919.c376598457@nixpkgs.nixlore.dev>
In-Reply-To: <37919@nixpkgs.nixlore.dev>
References: <37919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37919#issuecomment-376598457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37919&attempt_id=f2d5e258-92f0-4d83-9468-5c9cd1264953)

Attempted: coqPackages_8_6.bignums, coqPackages_8_7.bignums, coqPackages_8_8.bignums

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums
shrinking /nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums/lib/coq/8.6/user-contrib/Bignums/bignums_syntax_plugin.cmxs
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums/lib
patching script interpreter paths in /nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums
checking for references to /build in /nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums...
/nix/store/6g42hal1kbq10mqdp0vhb86zma2cqxd6-coq8.6-bignums
/nix/store/5lg5lqb4hnrxqf49dpl2abcylzzrl8pz-coq8.7-bignums
/nix/store/138w45wng6xyv717xld1kv7lskdl71h5-coq8.8-bignums
```
