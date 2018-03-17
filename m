From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: 5.0.0 -> 5.0.0a
Date: Sat, 17 Mar 2018 07:43:37 +0000
Message-ID: <37227.c373901549@nixpkgs.nixlore.dev>
In-Reply-To: <37227@nixpkgs.nixlore.dev>
References: <37227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37227#issuecomment-373901549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37227&attempt_id=19228b8b-ae0f-49a9-808e-b5d5a74220a9)

Attempted: most

Partial log (click to expand)
```
make[1]: Leaving directory '/build/most-5.0.0a/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a
shrinking /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a/bin/most
gzipping man pages under /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a/bin
patching script interpreter paths in /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a
checking for references to /build in /nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a...
/nix/store/hl99dyzq83jifdjg00d4zcdxj3j6hqxy-most-5.0.0a
```
