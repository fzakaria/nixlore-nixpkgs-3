From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 18:19:06 +0000
Message-ID: <45970.c418172707@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418172707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=67cd5c3c-2548-43d5-a88d-277e2d2626fc)

Attempted: skawarePackages.nsss

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/00z4k71677i224d2rhrr8vck8zi6vysv-nsss-0.0.1.0-lib/lib
patching script interpreter paths in /nix/store/00z4k71677i224d2rhrr8vck8zi6vysv-nsss-0.0.1.0-lib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9c8r0wyywk2c9hl0s61v55i9gz0lcdj2-nsss-0.0.1.0-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2m9i3diqv8kl4ja7n2bd2dgps5jhf03v-nsss-0.0.1.0-doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/syc16wifhvl7xbda7z6d38qmg67giivw-nsss-0.0.1.0
Checking for remaining source files
/nix/store/9vf2ajdipzs12vj86ashv98j18f27vk8-nsss-0.0.1.0-bin
```
