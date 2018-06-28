From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Thu, 28 Jun 2018 20:25:00 +0000
Message-ID: <41722.c401162057@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-401162057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=e4453b05-50df-4d3f-b627-e842169364fa)

Attempted: hiawatha

Partial log (click to expand)
```
shrinking /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/sbin/wigwam
shrinking /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/sbin/cgi-wrapper
shrinking /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/bin/ssi-cgi
gzipping man pages under /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/bin  /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/sbin
patching script interpreter paths in /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1
checking for references to /build in /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1...
moving /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/sbin/* to /nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1/bin
/nix/store/0dvfknysdyam8jyvwfxh335g9fg22n64-hiawatha-10.8.1
```
