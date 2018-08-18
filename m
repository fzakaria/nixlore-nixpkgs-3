From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmatrixclient: enable Darwin platform
Date: Sat, 18 Aug 2018 16:09:44 +0000
Message-ID: <45293.c414068827@nixpkgs.nixlore.dev>
In-Reply-To: <45293@nixpkgs.nixlore.dev>
References: <45293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45293#issuecomment-414068827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45293&attempt_id=dbfca731-33de-48d1-a6f8-984a6cfa9767)

Attempted: libqmatrixclient

Partial log (click to expand)
```
-- Installing: /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/lib/cmake/QMatrixClient/QMatrixClientTargets-release.cmake
-- Installing: /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/lib/cmake/QMatrixClient/QMatrixClientConfig.cmake
-- Installing: /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/lib/cmake/QMatrixClient/QMatrixClientConfigVersion.cmake
-- Installing: /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/bin/qmc-example
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/lib  /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2/bin
patching script interpreter paths in /nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2
postPatchMkspecs
/nix/store/bmiz681ngr1zyqlixqz1gwxb3j8nnqw0-libqmatrixclient-0.3.0.2
```
