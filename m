From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Wed, 08 Aug 2018 22:40:46 +0000
Message-ID: <44767.c411576432@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-411576432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=f0941432-e353-47bc-8fd4-5dea98bb6652)

Attempted: libgcc

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/v348wqa26s8lgsqnsa0mgnpnzz0438f3-libgcc-7.3.0-dev
/nix/store/0mdm8qw4b8992gjsw63v76084cd1gjcy-binutils-2.30/bin/strip is /nix/store/0mdm8qw4b8992gjsw63v76084cd1gjcy-binutils-2.30/bin/strip
stripping (with command /nix/store/0mdm8qw4b8992gjsw63v76084cd1gjcy-binutils-2.30/bin/strip and flags -S) in /nix/store/v348wqa26s8lgsqnsa0mgnpnzz0438f3-libgcc-7.3.0-dev/lib
patching script interpreter paths in /nix/store/v348wqa26s8lgsqnsa0mgnpnzz0438f3-libgcc-7.3.0-dev
checking for references to /build in /nix/store/v348wqa26s8lgsqnsa0mgnpnzz0438f3-libgcc-7.3.0-dev...
/nix/store/016xsvfqrm15kgjlbfss6gqa46v4m9nw-libgcc-7.3.0
```
