From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golint: 20180208 -> 20181026
Date: Fri, 23 Nov 2018 11:06:18 +0000
Message-ID: <50908.c441213105@nixpkgs.nixlore.dev>
In-Reply-To: <50908@nixpkgs.nixlore.dev>
References: <50908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50908#issuecomment-441213105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50908&attempt_id=80fa88f6-53e9-4184-a24c-8f3fe329a724)

Attempted: golint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin
shrinking /nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin/bin/golint
cannot find section .dynamic
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin/bin
patching script interpreter paths in /nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin
checking for references to /build in /nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin...
cannot find section .dynamic
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/n4cvfz8ss0zcalska2j4p65mzpsiy5gc-lint-20181026-c67002c-bin
```
