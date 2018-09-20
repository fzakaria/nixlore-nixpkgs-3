From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix location of z3 executable
Date: Thu, 20 Sep 2018 11:02:41 +0000
Message-ID: <46956.c423141946@nixpkgs.nixlore.dev>
In-Reply-To: <46956@nixpkgs.nixlore.dev>
References: <46956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46956#issuecomment-423141946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46956&attempt_id=0ef3670d-6e40-4941-b5c4-0def1e0f01b6)

Attempted: haskellPackages.sbv

Partial log (click to expand)
```
Installing library in /nix/store/7v0xg9snsn15pyr9sljp89a8gy5cw4rn-sbv-7.10/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/sbv-7.10-6mxzPj6Ed7b9CGtfCh531I
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v0xg9snsn15pyr9sljp89a8gy5cw4rn-sbv-7.10/lib
patching script interpreter paths in /nix/store/7v0xg9snsn15pyr9sljp89a8gy5cw4rn-sbv-7.10
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/daxpnjsy0ybim5nc5rkqlznlcdlcw2a0-sbv-7.10-data
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/sn17c3h7fjy3k98yqzrrckg6cbg3s5hv-sbv-7.10-doc
/nix/store/7v0xg9snsn15pyr9sljp89a8gy5cw4rn-sbv-7.10
```
