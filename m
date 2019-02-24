From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build perl for Android
Date: Sun, 24 Feb 2019 14:15:54 +0000
Message-ID: <56274.c466781012@nixpkgs.nixlore.dev>
In-Reply-To: <56274@nixpkgs.nixlore.dev>
References: <56274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56274#issuecomment-466781012
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that is fishy, and I hope I don’t need it. But it is built when I run
```
nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.OpenGL
```
So maybe something is wrong with the Haskell cross-compiling setup?
