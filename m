From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.5 -> 2.6
Date: Mon, 07 May 2018 11:45:09 +0000
Message-ID: <40109.c387039692@nixpkgs.nixlore.dev>
In-Reply-To: <40109@nixpkgs.nixlore.dev>
References: <40109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40109#issuecomment-387039692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40109&attempt_id=dfc7986e-6a12-44f4-b67a-056974c1fb4a)

Attempted: fossil

Partial log (click to expand)
```
***** Ignored results: 5 ignored errors out of 35100 tests
***** Ignored failures: merge5-sqlite3-issue stash-1-diff stash-WY-1-CODE stash-3-2 stash-3-2-show-1
installing
mkdir -p /nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6/bin
mv fossil /nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6/bin
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6/bin
patching script interpreter paths in /nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6
/nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6
```
