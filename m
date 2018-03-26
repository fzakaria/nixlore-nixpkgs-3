From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.3.0 -> 7.0.0
Date: Mon, 26 Mar 2018 11:58:46 +0000
Message-ID: <37859.c376141067@nixpkgs.nixlore.dev>
In-Reply-To: <37859@nixpkgs.nixlore.dev>
References: <37859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37859#issuecomment-376141067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37859&attempt_id=fa5d437f-5c10-4227-a9db-35c57bf951fd)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0/man to /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0
shrinking /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0/bin/fd
gzipping man pages under /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0/bin
patching script interpreter paths in /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0
checking for references to /build in /nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0...
/nix/store/v3cxlppxnd1m2cqa6rwcinfwbk0j99nb-fd-7.0.0
```
