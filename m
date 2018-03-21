From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.1 -> 0.1.2
Date: Wed, 21 Mar 2018 14:05:08 +0000
Message-ID: <37537.c374948104@nixpkgs.nixlore.dev>
In-Reply-To: <37537@nixpkgs.nixlore.dev>
References: <37537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37537#issuecomment-374948104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37537&attempt_id=4be0ca6d-b75b-4442-a961-7ce756486f0e)

Attempted: openrct2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2
shrinking /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2/bin/openrct2
shrinking /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2/bin/openrct2-cli
gzipping man pages under /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2/lib  /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2/bin
patching script interpreter paths in /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2
checking for references to /build in /nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2...
/nix/store/7pyvwnzv3f67c1s8lycn108akpryincv-openrct2-0.1.2
```
