From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost fiber fix #47537
Date: Mon, 01 Oct 2018 20:43:06 +0000
Message-ID: <47540.c426055720@nixpkgs.nixlore.dev>
In-Reply-To: <47540@nixpkgs.nixlore.dev>
References: <47540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47540#issuecomment-426055720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47540&attempt_id=c76e60b9-aebb-449e-bc0d-8c4e5a8a8785)

Attempted: boost

Partial log (click to expand)
```
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_system.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_thread.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_timer.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_type_erasure.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_unit_test_framework.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5kwcacm5qz4ya0l5m4j6qkwgjcrd9xk0-boost-1.67_0-dev
/nix/store/ri5hqj06idnl0ag80bbbmxv0p27yvag5-boost-1.67_0
```
