From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Sat, 30 Dec 2017 02:23:59 +0000
Message-ID: <33155.r86023126@nixpkgs.nixlore.dev>
In-Reply-To: <33155@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#pullrequestreview-86023126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
ar: creating archive libfastpbkdf2.a
clang -std=c99 -O3 -g   -c -o bench.o bench.c
clang   bench.o fastpbkdf2.o  -lcrypto -o bench
clang -std=c99 -O3 -g   -c -o benchmulti.o benchmulti.c
clang   benchmulti.o fastpbkdf2.o  -lcrypto -o benchmulti
installing
post-installation fixup
stripping (with flags -S) in /nix/store/nbv2c5v8jdii9xrbc7jjxhjbrmxb9j9h-fastpbkdf2-1.0.0/lib 
patching script interpreter paths in /nix/store/nbv2c5v8jdii9xrbc7jjxhjbrmxb9j9h-fastpbkdf2-1.0.0
/nix/store/nbv2c5v8jdii9xrbc7jjxhjbrmxb9j9h-fastpbkdf2-1.0.0
```
