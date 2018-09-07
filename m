From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 01:17:19 +0000
Message-ID: <46253.c419289879@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419289879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=b3840bb1-c607-411f-8495-ced9cd986539)

Attempted: libatomic_ops

Partial log (click to expand)
```
Patching '/nix/store/5dphb3hwd5iiz5f1ag5jph7cnkdhws9k-libatomic_ops-7.6.6-dev/lib/pkgconfig/atomic_ops.pc' includedir to output /nix/store/5dphb3hwd5iiz5f1ag5jph7cnkdhws9k-libatomic_ops-7.6.6-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xkd82hqi0ck0a9yx5jphgs3g3pb3l356-libatomic_ops-7.6.6/lib
patching script interpreter paths in /nix/store/xkd82hqi0ck0a9yx5jphgs3g3pb3l356-libatomic_ops-7.6.6
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dphb3hwd5iiz5f1ag5jph7cnkdhws9k-libatomic_ops-7.6.6-dev/lib
patching script interpreter paths in /nix/store/5dphb3hwd5iiz5f1ag5jph7cnkdhws9k-libatomic_ops-7.6.6-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/m5bw4d3lgncwfklyxcsqidmmm431b6ap-libatomic_ops-7.6.6-doc
/nix/store/xkd82hqi0ck0a9yx5jphgs3g3pb3l356-libatomic_ops-7.6.6
```
