From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: last major updates before branch off
Date: Mon, 13 Aug 2018 12:49:42 +0000
Message-ID: <44973.c412506576@nixpkgs.nixlore.dev>
In-Reply-To: <44973@nixpkgs.nixlore.dev>
References: <44973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44973#issuecomment-412506576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44973&attempt_id=c3251cfc-b95a-4fd3-9f49-6a7b65d071c1)

Attempted: python, xcbuild

Partial log (click to expand)
```
strip is /nix/store/pw5hlidqwhzhdwll1m7asbhqqlmxssq6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0jfwcjbdjsilzx5p1lmbn7ds2pm7f7s-xcbuild-0.1.2-pre/lib  /nix/store/d0jfwcjbdjsilzx5p1lmbn7ds2pm7f7s-xcbuild-0.1.2-pre/bin
patching script interpreter paths in /nix/store/d0jfwcjbdjsilzx5p1lmbn7ds2pm7f7s-xcbuild-0.1.2-pre
checking for references to /build in /nix/store/d0jfwcjbdjsilzx5p1lmbn7ds2pm7f7s-xcbuild-0.1.2-pre...
building '/nix/store/434d8l30zhan7rzi708l5wxfvqjbz0hp-xcode-select.drv'...
building '/nix/store/f2j6zmg5m6pqqm7ii50v65lx65k1krai-xcrun.drv'...
building '/nix/store/l7r72rwyvy88g7v446ghgliks93h1xgh-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/7b64pg1wiwmrbn51mf29dvlz2b5yqavp-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/7b64pg1wiwmrbn51mf29dvlz2b5yqavp-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/7b64pg1wiwmrbn51mf29dvlz2b5yqavp-xcodebuild-0.1.2-pre...
```
