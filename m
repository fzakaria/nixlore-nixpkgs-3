From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 20:39:12 +0000
Message-ID: <45970.c418510069@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418510069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=70a6fce6-42b6-489b-9efc-fbf215311a03)

Attempted: skawarePackages.nsss

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hrq7h8hbrvsh9rhqavlasj8fvn0arkif-nsss-0.0.1.0-lib/lib
patching script interpreter paths in /nix/store/hrq7h8hbrvsh9rhqavlasj8fvn0arkif-nsss-0.0.1.0-lib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7flnicpy16fnpy8a1rhv8101kf1izjdk-nsss-0.0.1.0-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ni594i56bf6dnfh1bm9ap4h8d37kxvvd-nsss-0.0.1.0-doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pnjbskn5yh2a4jfdjkim2xkr1ac1kvd9-nsss-0.0.1.0
Checking for remaining source files
/nix/store/pgb32mrm0zv2v65nbnx5j4rz1a4dl0zg-nsss-0.0.1.0-bin
```
