From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 08:22:09 +0000
Message-ID: <38415.c378520426@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378520426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=838bae49-28dd-49da-b754-8f3732d4e8ef)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cmn97zbbzm2px7yga27k44x72gb68fjs-rocksdb-5.10.3-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/303f21fkgz11ra7xgyrgishm1aq5fn2d-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/303f21fkgz11ra7xgyrgishm1aq5fn2d-rocksdb-5.10.3
/nix/store/303f21fkgz11ra7xgyrgishm1aq5fn2d-rocksdb-5.10.3/lib/librocksdb.5.10.3.dylib: fixing dylib
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xai53adxx2p68wfxs8gnpjzpa7h92snr-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/xai53adxx2p68wfxs8gnpjzpa7h92snr-rocksdb-5.10.3-static
/nix/store/cmn97zbbzm2px7yga27k44x72gb68fjs-rocksdb-5.10.3-dev
```
