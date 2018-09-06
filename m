From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.12 -> 1.0.13
Date: Thu, 06 Sep 2018 18:08:00 +0000
Message-ID: <46173.c419189453@nixpkgs.nixlore.dev>
In-Reply-To: <46173@nixpkgs.nixlore.dev>
References: <46173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46173#issuecomment-419189453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46173&attempt_id=201d25b9-b5e5-4c5a-8c71-c650ddb4a1df)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
/nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/bin/qmake -install qinstall ../svn-all-fast-export.app /nix/store/31zh60glxhi0jlin8xhcl70s193zs4av-svn-all-fast-export-1.0.13/bin/svn-all-fast-export.app
strip /nix/store/31zh60glxhi0jlin8xhcl70s193zs4av-svn-all-fast-export-1.0.13/bin/svn-all-fast-export.app/Contents/MacOS/svn-all-fast-export
make[1]: Leaving directory '/private/tmp/nix-build-svn-all-fast-export-1.0.13.drv-0/source/src'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/31zh60glxhi0jlin8xhcl70s193zs4av-svn-all-fast-export-1.0.13/bin
patching script interpreter paths in /nix/store/31zh60glxhi0jlin8xhcl70s193zs4av-svn-all-fast-export-1.0.13
postPatchMkspecs
postPatchMkspecs
/nix/store/31zh60glxhi0jlin8xhcl70s193zs4av-svn-all-fast-export-1.0.13
```
