From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: disable parallel build
Date: Thu, 05 Apr 2018 12:33:06 +0000
Message-ID: <38462.c378920066@nixpkgs.nixlore.dev>
In-Reply-To: <38462@nixpkgs.nixlore.dev>
References: <38462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38462#issuecomment-378920066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38462&attempt_id=6e36df25-512e-4356-a0b3-6cf19848426f)

Attempted: tome4

Partial log (click to expand)
```
cp ../bin/Release/t-engine ../
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5
shrinking /nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5/share/tome4/t-engine
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5/bin
patching script interpreter paths in /nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5
checking for references to /tmp/nix-build-tome4-1.5.5.drv-0 in /nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5...
/nix/store/dw86hrnnz2qjap1ys94190gpgwk7p0dw-tome4-1.5.5
```
