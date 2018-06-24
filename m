From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x2goclient: fix build with qt 5.11
Date: Sun, 24 Jun 2018 18:20:26 +0000
Message-ID: <42382.c399776466@nixpkgs.nixlore.dev>
In-Reply-To: <42382@nixpkgs.nixlore.dev>
References: <42382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42382#issuecomment-399776466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42382&attempt_id=9076045f-1139-4e79-ba15-779a57d270d8)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0
shrinking /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0/bin
patching script interpreter paths in /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0
checking for references to /build in /nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0...
postPatchMkspecs
/nix/store/wij93mpj2qdvk75pp77vwcjzimskzyg3-x2goclient-4.1.2.0
```
