From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.18.0 -> 0.19.0
Date: Wed, 24 Oct 2018 08:56:54 +0000
Message-ID: <48813.c432573027@nixpkgs.nixlore.dev>
In-Reply-To: <48813@nixpkgs.nixlore.dev>
References: <48813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48813#issuecomment-432573027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48813&attempt_id=31923c8a-ce79-46aa-a35e-3626164f71fb)

Attempted: opensc

Partial log (click to expand)
```
shrinking /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/lib/onepin-opensc-pkcs11.so
shrinking /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/lib/pkcs11-spy.so
shrinking /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/lib/opensc-pkcs11.so
shrinking /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/lib/libopensc.so.6.0.0
gzipping man pages under /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/lib  /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0/bin
patching script interpreter paths in /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0
checking for references to /build in /nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0...
/nix/store/vda6dlgyqajf26zzzxjv3v987ag9n9f5-opensc-0.19.0
```
