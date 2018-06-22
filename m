From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 13:47:57 +0000
Message-ID: <42371.c399448394@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-399448394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=9b0c835e-294a-42bb-bcd3-ae68d862f53a)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0
shrinking /nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0/bin/cntr
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0/bin
patching script interpreter paths in /nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0
checking for references to /build in /nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0...
/nix/store/k8y02g8iby243h420sh6wqsz9x2w3hnq-hook
/nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0
```
