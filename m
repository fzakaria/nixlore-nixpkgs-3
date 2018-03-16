From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.0
Date: Fri, 16 Mar 2018 13:35:58 +0000
Message-ID: <37171.c373714853@nixpkgs.nixlore.dev>
In-Reply-To: <37171@nixpkgs.nixlore.dev>
References: <37171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37171#issuecomment-373714853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37171&attempt_id=6152cdb6-b850-4844-85ce-08ab33d5fd5e)

Attempted: dehydrated

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0/bin
patching script interpreter paths in /nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0
/nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0...
/nix/store/i596g294cbwbmz27x89j79kr2lspplbc-dehydrated-0.6.0
```
