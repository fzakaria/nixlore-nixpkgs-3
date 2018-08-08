From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 12:03:05 +0000
Message-ID: <44650.c411381673@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411381673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=745ab89c-f1f8-4dfb-905a-33f930a709ab)

Attempted: radare2-cutter

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2

Partial log (click to expand)
```
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_fs.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_core.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_magic.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_parse.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_asm.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_debug.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_util.2.8.0-git.dylib: fixing dylib
/nix/store/9nq2zkj8a44vqawv5xp8hjk4ll55xij3-radare2-for-cutter-1.6/lib/libr_bp.2.8.0-git.dylib: fixing dylib
cannot build derivation '/nix/store/hncvk2b3xb8y22xliz6bzjvlwhjdg8rj-radare2-cutter-1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hncvk2b3xb8y22xliz6bzjvlwhjdg8rj-radare2-cutter-1.6.drv' failed
```
