From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Thu, 30 Aug 2018 08:59:59 +0000
Message-ID: <45764.c417244402@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417244402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=a8418d84-fd0e-47a1-bdb5-d42aca2a524d)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/sbfqdhg3fnfslpc2h23dcc92mlas6w2n-pango-1.42.4/lib/libpango-1.0.so.0.4200.4
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sbfqdhg3fnfslpc2h23dcc92mlas6w2n-pango-1.42.4/lib
patching script interpreter paths in /nix/store/sbfqdhg3fnfslpc2h23dcc92mlas6w2n-pango-1.42.4
checking for references to /build in /nix/store/sbfqdhg3fnfslpc2h23dcc92mlas6w2n-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/plm5vrja1xzk2ya3cmcv8qdk13w41mby-pango-1.42.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/plm5vrja1xzk2ya3cmcv8qdk13w41mby-pango-1.42.4-devdoc
checking for references to /build in /nix/store/plm5vrja1xzk2ya3cmcv8qdk13w41mby-pango-1.42.4-devdoc...
/nix/store/5k5fgl3zc3sryj6c3bjwfijf10n493cb-pango-1.42.4-bin
```
