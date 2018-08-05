From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.5.1 -> 3.6.1
Date: Sun, 05 Aug 2018 14:16:04 +0000
Message-ID: <44481.c410523087@nixpkgs.nixlore.dev>
In-Reply-To: <44481@nixpkgs.nixlore.dev>
References: <44481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44481#issuecomment-410523087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44481&attempt_id=80ec8788-ff5f-4afe-a14b-088003d4a78c)

Attempted: antibody

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin
shrinking /nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin/bin/antibody
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin/bin
patching script interpreter paths in /nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin
checking for references to /build in /nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/5ma1ra0lr8c0pdwqzb8kwli3l9xh6fjw-antibody-3.6.1-bin
```
