From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: disable system Python.framework detection
Date: Tue, 03 Jul 2018 20:10:51 +0000
Message-ID: <42933.c402278257@nixpkgs.nixlore.dev>
In-Reply-To: <42933@nixpkgs.nixlore.dev>
References: <42933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42933#issuecomment-402278257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42933&attempt_id=cfe7b8a2-1c42-4148-a39d-055e749eaac5)

Attempted: boost

Partial log (click to expand)
```
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_system.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_thread.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_timer.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_type_erasure.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_unit_test_framework.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6afdz5jq5if1dwapkg4lczz6xyhpp7ml-boost-1.67_0-dev
/nix/store/aq9p9d3kg814yi0q49371csn8i2hj7fa-boost-1.67_0
```
