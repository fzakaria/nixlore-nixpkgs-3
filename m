From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 03:45:18 +0000
Message-ID: <33155.r85909697@nixpkgs.nixlore.dev>
In-Reply-To: <33155@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#pullrequestreview-85909697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
gcc   bench.o fastpbkdf2.o  -lcrypto -o bench
gcc -std=c99 -O3 -g   -c -o benchmulti.o benchmulti.c
gcc   benchmulti.o fastpbkdf2.o  -lcrypto -o benchmulti
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vb5mpsfyph2slfsq8r5kknpphiqb3sy2-fastpbkdf2-1.0.0
stripping (with flags -S) in /nix/store/vb5mpsfyph2slfsq8r5kknpphiqb3sy2-fastpbkdf2-1.0.0/lib
patching script interpreter paths in /nix/store/vb5mpsfyph2slfsq8r5kknpphiqb3sy2-fastpbkdf2-1.0.0
checking for references to /build in /nix/store/vb5mpsfyph2slfsq8r5kknpphiqb3sy2-fastpbkdf2-1.0.0...
/nix/store/vb5mpsfyph2slfsq8r5kknpphiqb3sy2-fastpbkdf2-1.0.0
```
