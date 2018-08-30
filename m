From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 17:21:12 +0000
Message-ID: <45778.c417399064@nixpkgs.nixlore.dev>
In-Reply-To: <45778@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#issuecomment-417399064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45778&attempt_id=cc480546-e41f-41cd-b956-0a2876c32df3)

Attempted: kythe

Partial log (click to expand)
```
shrinking /nix/store/hdkam4hjccgv51cr209dl3p6nchw5sby-kythe-0.0.28/indexers/go_indexer
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hdkam4hjccgv51cr209dl3p6nchw5sby-kythe-0.0.28
/nix/store/hdkam4hjccgv51cr209dl3p6nchw5sby-kythe-0.0.28/extractors/javac-wrapper.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hdkam4hjccgv51cr209dl3p6nchw5sby-kythe-0.0.28...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/hdkam4hjccgv51cr209dl3p6nchw5sby-kythe-0.0.28
```
