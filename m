From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.tig: 2.4.0 -> 2.4.1
Date: Thu, 16 Aug 2018 19:28:57 +0000
Message-ID: <45137.c413658480@nixpkgs.nixlore.dev>
In-Reply-To: <45137@nixpkgs.nixlore.dev>
References: <45137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45137#issuecomment-413658480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45137&attempt_id=8d3a44ad-b1bc-40bf-88dc-3da8f5edd685)

Attempted: gitAndTools.tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1
shrinking /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1/bin/.tig-wrapped
gzipping man pages under /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1/bin
patching script interpreter paths in /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1
checking for references to /build in /nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1...
/nix/store/2w8n7ryr9vndalfflxyq14f5kliwi597-tig-2.4.1
```
