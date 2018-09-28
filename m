From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Fri, 28 Sep 2018 17:30:24 +0000
Message-ID: <47448.c425509531@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#issuecomment-425509531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47448&attempt_id=4d02930d-ab1e-4a1a-8cf5-23541da54594)

Attempted: bazel-watcher

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09
shrinking /nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09/bin/ibazel
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09/bin
patching script interpreter paths in /nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09
checking for references to /build in /nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09...
cannot find section .dynamic
/nix/store/cp2p2x3h8n66y3v7rl9kjy32z6ijix6d-bazel-watcher-2018-09-09
```
