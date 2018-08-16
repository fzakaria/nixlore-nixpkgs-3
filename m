From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.7 -> 0.8.9
Date: Thu, 16 Aug 2018 19:36:07 +0000
Message-ID: <45139.c413660363@nixpkgs.nixlore.dev>
In-Reply-To: <45139@nixpkgs.nixlore.dev>
References: <45139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45139#issuecomment-413660363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45139&attempt_id=d0a68abd-05ad-4280-8c9a-7fb5b3571b13)

Attempted: urlscan

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9
gzipping man pages under /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9/lib  /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9/bin
patching script interpreter paths in /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9
checking for references to /build in /nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9...
wrapping `/nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9/bin/urlscan'...
/nix/store/bk2hdw3c7mac5m4ldxy4yvgckcp9pmad-urlscan-0.8.9
```
