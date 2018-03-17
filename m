From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4: 4.7 -> 4.7.1
Date: Sat, 17 Mar 2018 09:20:25 +0000
Message-ID: <37237.c373906378@nixpkgs.nixlore.dev>
In-Reply-To: <37237@nixpkgs.nixlore.dev>
References: <37237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37237#issuecomment-373906378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37237&attempt_id=f364c303-6eb9-4a04-86f9-41c46d5de123)

Attempted: antlr4

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/67gnlc8adbc3a0fgzm0mk3zjpyfw52ab-antlr-4.7.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/67gnlc8adbc3a0fgzm0mk3zjpyfw52ab-antlr-4.7.1/bin 
patching script interpreter paths in /nix/store/67gnlc8adbc3a0fgzm0mk3zjpyfw52ab-antlr-4.7.1
checking for references to /tmp/nix-build-antlr-4.7.1.drv-0 in /nix/store/67gnlc8adbc3a0fgzm0mk3zjpyfw52ab-antlr-4.7.1...
/nix/store/67gnlc8adbc3a0fgzm0mk3zjpyfw52ab-antlr-4.7.1
```
