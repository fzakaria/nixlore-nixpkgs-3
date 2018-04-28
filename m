From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 00:50:57 +0000
Message-ID: <39634.c385126884@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385126884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39634&attempt_id=5acaefa3-3021-4ed0-ba2f-a3daffdc3808)

Attempted: libressl, netcat-gnu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/54manzdzmz76b478pjqw6brvs5jn4m7y-libressl-2.5.5-bin/bin
patching script interpreter paths in /nix/store/54manzdzmz76b478pjqw6brvs5jn4m7y-libressl-2.5.5-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fgs67frjn3qz4fnkzqc12k1fmpfnim8c-libressl-2.5.5-dev/lib
patching script interpreter paths in /nix/store/fgs67frjn3qz4fnkzqc12k1fmpfnim8c-libressl-2.5.5-dev
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8v9sxmabj4xbwhxnpd2haqjl6ksi57aq-libressl-2.5.5/lib
patching script interpreter paths in /nix/store/8v9sxmabj4xbwhxnpd2haqjl6ksi57aq-libressl-2.5.5
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s01404lk42kdhxkaxqqiafhh5rnl4j2l-libressl-2.5.5-man
```
