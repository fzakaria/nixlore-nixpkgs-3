From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpage: 2.5.6 -> 2.5.7
Date: Thu, 28 Jun 2018 00:55:10 +0000
Message-ID: <42689.c400876626@nixpkgs.nixlore.dev>
In-Reply-To: <42689@nixpkgs.nixlore.dev>
References: <42689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42689#issuecomment-400876626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42689&attempt_id=dda3707e-e6ec-4981-a7fc-e886d188fd8f)

Attempted: mpage

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7/man to /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7
shrinking /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7/bin/mpage
gzipping man pages under /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7/bin
patching script interpreter paths in /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7
checking for references to /build in /nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7...
/nix/store/lihkcsdn6hxz8cqf6vryrvd3rmqnh7ra-mpage-2.5.7
```
