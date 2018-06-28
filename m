From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.29 -> 1.3.30
Date: Thu, 28 Jun 2018 04:56:33 +0000
Message-ID: <42704.c400910692@nixpkgs.nixlore.dev>
In-Reply-To: <42704@nixpkgs.nixlore.dev>
References: <42704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42704#issuecomment-400910692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42704&attempt_id=1de1a4e7-09c8-4cdd-a244-e98560e71545)

Attempted: graphicsmagick

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/lib  /nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/bin
patching script interpreter paths in /nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/lib/libGraphicsMagick++.12.dylib: fixing dylib
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/lib/libGraphicsMagick.3.dylib: fixing dylib
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30/lib/libGraphicsMagickWand.2.dylib: fixing dylib
/nix/store/mbj9r7i1fn013pbgn4zx296jsd5hw677-graphicsmagick-1.3.30
```
