From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine updates
Date: Wed, 30 May 2018 18:13:20 +0000
Message-ID: <41204.c393263487@nixpkgs.nixlore.dev>
In-Reply-To: <41204@nixpkgs.nixlore.dev>
References: <41204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41204#issuecomment-393263487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41204&attempt_id=33f9cc6c-2e79-4335-84e4-4755d4f6b4ad)

Attempted: winetricks

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1
shrinking /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1/bin/zenity
gzipping man pages under /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1/bin
patching script interpreter paths in /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1
checking for references to /build in /nix/store/p943f2yjqcylin5yb0lic18x950b3pbs-zenity-2.32.1...
cannot build derivation '/nix/store/zpxm1wc5w1yilqvvmyk7bqc367c55rv0-winetricks-20180513.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zpxm1wc5w1yilqvvmyk7bqc367c55rv0-winetricks-20180513.drv' failed
```
