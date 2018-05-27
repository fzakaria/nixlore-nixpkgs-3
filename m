From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Sun, 27 May 2018 19:13:00 +0000
Message-ID: <41086.c392358100@nixpkgs.nixlore.dev>
In-Reply-To: <41086@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#issuecomment-392358100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41086&attempt_id=4aaed926-2c71-4148-a67a-0f55f1829a56)

Attempted: python2Packages.pyezminc

The following builds were skipped because they don't evaluate on x86_64-linux: python3Packages.pyezminc

Partial log (click to expand)
```
Successfully installed pyezminc-1.2
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01
shrinking /nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01/lib/python2.7/site-packages/pyezminc.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01/lib
patching script interpreter paths in /nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01
checking for references to /build in /nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01...
/nix/store/kj5j4s2v0sq580fg231hykpq77n67bzm-python2.7-pyezminc-1.2.01
```
