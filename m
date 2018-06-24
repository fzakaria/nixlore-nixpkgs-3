From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.21.1 -> 3.21.3
Date: Sun, 24 Jun 2018 03:39:17 +0000
Message-ID: <42474.c399726561@nixpkgs.nixlore.dev>
In-Reply-To: <42474@nixpkgs.nixlore.dev>
References: <42474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42474#issuecomment-399726561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42474&attempt_id=53d51ab6-199a-4442-a6d2-b9aa52da5526)

Attempted: mopidy-iris

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxr2d3slgbbzgckznb7ipfhi26bzj8d4-gst-python-1.14.0/lib
patching script interpreter paths in /nix/store/mxr2d3slgbbzgckznb7ipfhi26bzj8d4-gst-python-1.14.0
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
cannot build derivation '/nix/store/9g0iym6yczxdr7vhggcqqb63w9cmn92h-mopidy-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1w6lr72ags7b977y6zyb2icvpb3h23yl-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cr0rjxx0jam5mkqr3x6b852978yr6sl0-Mopidy-Iris-3.21.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cr0rjxx0jam5mkqr3x6b852978yr6sl0-Mopidy-Iris-3.21.3.drv' failed
```
