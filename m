From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Wed, 12 Sep 2018 19:11:36 +0000
Message-ID: <46551.c420764296@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420764296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=f25ae6bc-72f5-4769-97ad-92a3a3e2a6a8)

Attempted: scs

Partial log (click to expand)
```
scs pri obj= 0.525046
scs dua obj = 0.525044
installing
post-installation fixup
/nix/store/pxhznh2fiscxphbval3c2i3hhjgds81q-scs-2.0.2/lib/libscsdir.dylib: fixing dylib
/nix/store/pxhznh2fiscxphbval3c2i3hhjgds81q-scs-2.0.2/lib/libscsindir.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxhznh2fiscxphbval3c2i3hhjgds81q-scs-2.0.2/lib
patching script interpreter paths in /nix/store/pxhznh2fiscxphbval3c2i3hhjgds81q-scs-2.0.2
/nix/store/pxhznh2fiscxphbval3c2i3hhjgds81q-scs-2.0.2
```
