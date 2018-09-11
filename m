From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 4d5928e
Date: Tue, 11 Sep 2018 22:54:38 +0000
Message-ID: <46509.c420453352@nixpkgs.nixlore.dev>
In-Reply-To: <46509@nixpkgs.nixlore.dev>
References: <46509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46509#issuecomment-420453352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46509&attempt_id=45980f43-3e5c-434c-881a-f115791585c8)

Attempted: bazel-watcher

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09
shrinking /nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09/bin/ibazel
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09/bin
patching script interpreter paths in /nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09
checking for references to /build in /nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09...
cannot find section .dynamic
/nix/store/pksq8x5c0by92d2f19vwh0gq503xz4nb-bazel-watcher-2018-09-09
```
