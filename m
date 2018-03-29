From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmowgli: 0.9.50 -> 2.1.3
Date: Thu, 29 Mar 2018 23:11:24 +0000
Message-ID: <38086.c377399909@nixpkgs.nixlore.dev>
In-Reply-To: <38086@nixpkgs.nixlore.dev>
References: <38086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38086#issuecomment-377399909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38086&attempt_id=c0874be5-2ddc-4c70-ae8c-b9b01846361b)

Attempted: libmowgli

Partial log (click to expand)
```
Install: libmowgli-2.so
Install: mowgli.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3
shrinking /nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3/lib/libmowgli-2.so.0.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3/lib
patching script interpreter paths in /nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3
checking for references to /build in /nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3...
/nix/store/2dwfl61xs1bwl8xkml0asgxpwcg33n2k-libmowgli-2.1.3
```
