From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.1 -> 0.2.2
Date: Sun, 14 Oct 2018 14:32:23 +0000
Message-ID: <48410.c429631224@nixpkgs.nixlore.dev>
In-Reply-To: <48410@nixpkgs.nixlore.dev>
References: <48410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48410#issuecomment-429631224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48410&attempt_id=188d40eb-210b-41ae-9c73-878100e2b327)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2
shrinking /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2/lib/libopenshot.so.0.2.2
shrinking /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2/lib/python3.6/site-packages/_openshot.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2/lib
patching script interpreter paths in /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2
checking for references to /build in /nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2...
postPatchMkspecs
/nix/store/0ixp7qrrc9rkfwqmyg2h0wi97540f9hv-libopenshot-0.2.2
```
