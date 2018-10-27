From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmatrixclient: 0.3.0.2 -> 0.4.0
Date: Sat, 27 Oct 2018 17:11:51 +0000
Message-ID: <49281.c433638263@nixpkgs.nixlore.dev>
In-Reply-To: <49281@nixpkgs.nixlore.dev>
References: <49281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49281#issuecomment-433638263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49281&attempt_id=b1d270e3-1cba-43af-b926-ec619dc5c5c1)

Attempted: libqmatrixclient

Partial log (click to expand)
```
-- Installing: /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/lib/cmake/QMatrixClient/QMatrixClientTargets-release.cmake
-- Installing: /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/lib/cmake/QMatrixClient/QMatrixClientConfig.cmake
-- Installing: /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/lib/cmake/QMatrixClient/QMatrixClientConfigVersion.cmake
-- Installing: /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/bin/qmc-example
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/lib  /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0/bin
patching script interpreter paths in /nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0
postPatchMkspecs
/nix/store/306ap8hskfwks9wa8zn1mdq5vqnxmdz6-libqmatrixclient-0.4.0
```
