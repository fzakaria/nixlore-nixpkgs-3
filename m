From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.2 -> 0.2.0
Date: Sat, 23 Jun 2018 12:38:23 +0000
Message-ID: <42395.c399674945@nixpkgs.nixlore.dev>
In-Reply-To: <42395@nixpkgs.nixlore.dev>
References: <42395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42395#issuecomment-399674945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42395&attempt_id=43295f7b-32a0-4e8b-81d8-39d6d88754a2)

Attempted: nix-du

Partial log (click to expand)
```
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_thread.dylib: fixing dylib
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_timer.dylib: fixing dylib
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_type_erasure.dylib: fixing dylib
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_unit_test_framework.dylib: fixing dylib
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/d30wadhgv8rpfn33kh58w6b1q5r1sqwi-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/42hn1ipdn2bwdnxxrds98d9xxlwza9qg-boost-1.67_0-dev
cannot build derivation '/nix/store/259cf669mrzjq3cf02c2fd3nrfk8089f-nix-du-0.2.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/259cf669mrzjq3cf02c2fd3nrfk8089f-nix-du-0.2.0.drv' failed
```
