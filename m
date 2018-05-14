From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.375 -> 1.9.0.381
Date: Mon, 14 May 2018 08:09:41 +0000
Message-ID: <40477.c388732373@nixpkgs.nixlore.dev>
In-Reply-To: <40477@nixpkgs.nixlore.dev>
References: <40477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40477#issuecomment-388732373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40477&attempt_id=956d5048-5fd4-4ffe-a1fd-e9c99365ca47)

Attempted: clojure

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r78nrn8ks14jx37phlkv1w2p5zfqp438-clojure-1.9.0.381
/nix/store/r78nrn8ks14jx37phlkv1w2p5zfqp438-clojure-1.9.0.381/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/r78nrn8ks14jx37phlkv1w2p5zfqp438-clojure-1.9.0.381/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/r78nrn8ks14jx37phlkv1w2p5zfqp438-clojure-1.9.0.381...
shrinking RPATHs of ELF executables and libraries in /nix/store/sy8b01329di6b5n7i0q9vad6zw83sa4d-clojure-1.9.0.381-prefix
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy8b01329di6b5n7i0q9vad6zw83sa4d-clojure-1.9.0.381-prefix/libexec
patching script interpreter paths in /nix/store/sy8b01329di6b5n7i0q9vad6zw83sa4d-clojure-1.9.0.381-prefix
checking for references to /build in /nix/store/sy8b01329di6b5n7i0q9vad6zw83sa4d-clojure-1.9.0.381-prefix...
/nix/store/r78nrn8ks14jx37phlkv1w2p5zfqp438-clojure-1.9.0.381
```
