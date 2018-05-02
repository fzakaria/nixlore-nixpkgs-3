From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.0.9 -> 1.1.0
Date: Wed, 02 May 2018 22:41:16 +0000
Message-ID: <39880.c386143702@nixpkgs.nixlore.dev>
In-Reply-To: <39880@nixpkgs.nixlore.dev>
References: <39880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39880#issuecomment-386143702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39880&attempt_id=6a584d84-decf-4b25-ae53-1ed8de222d62)

Attempted: libnftnl

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnftnl-1.1.0'
make[1]: Leaving directory '/build/libnftnl-1.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0
shrinking /nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0/lib/libnftnl.so.7.2.0
strip is /nix/store/mlcnqzwci6q9cw1zfsfzzdphcyjks2n5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0/lib
patching script interpreter paths in /nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0
checking for references to /build in /nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0...
/nix/store/7dyq1glg30kjfdlaxayljcfvxzic2n2b-libnftnl-1.1.0
```
