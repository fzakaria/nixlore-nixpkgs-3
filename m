From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Increase build timout to two days
Date: Mon, 30 Jul 2018 11:17:44 +0000
Message-ID: <44225.c408829849@nixpkgs.nixlore.dev>
In-Reply-To: <44225@nixpkgs.nixlore.dev>
References: <44225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44225#issuecomment-408829849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44225&attempt_id=9defca70-70a7-418a-80d1-2ad0252f16a6)

Attempted: chromium

Partial log (click to expand)
```
[921/30499] ACTION //content/public/app:utility_manifest(//build/toolchain/linux:x64)
[922/30499] STAMP obj/content/public/app/utility_manifest.stamp
[923/30499] ACTION //content/public/app:renderer_manifest(//build/toolchain/linux:x64)
[924/30499] STAMP obj/content/public/app/renderer_manifest.stamp
[925/30499] STAMP obj/components/omnibox/browser/omnibox_vector_icons.stamp
[926/30499] STAMP obj/components/omnibox/common/common.stamp
[927/30499] CXX obj/courgette/courgette_lib/sssort.o
building of '/nix/store/rnv1nib759ladx1pi010b6na14mqhy60-chromium-68.0.3440.75.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bchfdrz023lxkjgldcd6np7jx9kdrynv-chromium-68.0.3440.75.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bchfdrz023lxkjgldcd6np7jx9kdrynv-chromium-68.0.3440.75.drv' failed
```
