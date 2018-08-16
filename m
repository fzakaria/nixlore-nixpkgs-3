From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.7 -> 0.8.9
Date: Thu, 16 Aug 2018 19:37:15 +0000
Message-ID: <45139.c413660666@nixpkgs.nixlore.dev>
In-Reply-To: <45139@nixpkgs.nixlore.dev>
References: <45139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45139#issuecomment-413660666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45139&attempt_id=5555d7e2-6deb-4dc3-98b8-e962d94ae471)

Attempted: urlscan

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9
gzipping man pages under /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9/lib  /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9/bin
patching script interpreter paths in /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9
checking for references to /build in /nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9...
wrapping `/nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9/bin/urlscan'...
/nix/store/a7pk96kqdij6xqm3kzxks0dd19ff9fwk-urlscan-0.8.9
```
