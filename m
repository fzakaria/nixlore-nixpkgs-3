From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 00:04:30 +0000
Message-ID: <37672.c375497003@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375497003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=be48df49-10d3-4758-afae-e531d446ec9e)

Attempted: git

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8
shrinking /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8/bin/utf8trans
gzipping man pages under /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8/share/man/
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8/bin
patching script interpreter paths in /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8
/nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8/bin/.sgml2xml-isoent-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mvcc1mnx7kzm0nvbw1isnh41aaan3flk-docbook2X-0.8.8...
cannot build derivation '/nix/store/sz8xl1qfx0yi9hvaydbaxpybmhcbqim2-git-2.16.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sz8xl1qfx0yi9hvaydbaxpybmhcbqim2-git-2.16.3.drv' failed
```
