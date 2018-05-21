From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.8.6 -> 0.9.0
Date: Mon, 21 May 2018 03:46:27 +0000
Message-ID: <40864.c390545568@nixpkgs.nixlore.dev>
In-Reply-To: <40864@nixpkgs.nixlore.dev>
References: <40864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40864#issuecomment-390545568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40864&attempt_id=06470ce3-f46f-4b7a-8e02-04ddc8ac1fa5)

Attempted: ddcutil

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0
shrinking /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0/bin/ddcutil
shrinking /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0/lib/libddcutil.so.0.0.0
gzipping man pages under /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0/lib  /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0/bin
patching script interpreter paths in /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0
checking for references to /build in /nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0...
/nix/store/sqwj6km211wfg0322zb298ppa9921gad-ddcutil-0.9.0
```
