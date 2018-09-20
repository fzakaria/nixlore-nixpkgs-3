From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.5 -> 0.7.6
Date: Thu, 20 Sep 2018 15:25:42 +0000
Message-ID: <46995.c423225951@nixpkgs.nixlore.dev>
In-Reply-To: <46995@nixpkgs.nixlore.dev>
References: <46995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46995#issuecomment-423225951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46995&attempt_id=ed81e865-2773-4f2a-8c3a-0b59c3c31fe1)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6
gzipping man pages under /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6/bin
patching script interpreter paths in /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6
/nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6...
/nix/store/wjr8akddpx8f50h8pp609m23szy6myh2-mwic-0.7.6
```
