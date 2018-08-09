From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sad: fix build
Date: Thu, 09 Aug 2018 20:35:04 +0000
Message-ID: <44837.c411888247@nixpkgs.nixlore.dev>
In-Reply-To: <44837@nixpkgs.nixlore.dev>
References: <44837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44837#issuecomment-411888247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44837&attempt_id=cd0d0a6a-cf67-4298-89bc-fac1227d310b)

Attempted: sad

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25
shrinking /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25/bin/alice
shrinking /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25/provers/moses
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25/bin
patching script interpreter paths in /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25
checking for references to /build in /nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25...
/nix/store/18v77x84sjgyh55xcfz88mrqh1jqncv9-system-for-automated-deduction-2.3.25
```
