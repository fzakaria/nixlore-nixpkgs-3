From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: 0.8.0 -> 0.9.0
Date: Fri, 23 Feb 2018 04:35:19 +0000
Message-ID: <35376.c367907190@nixpkgs.nixlore.dev>
In-Reply-To: <35376@nixpkgs.nixlore.dev>
References: <35376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35376#issuecomment-367907190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35376&attempt_id=83328de8-6fff-4a1f-91aa-6357d2ae004a)

Partial log (click to expand)
```
shrinking /nix/store/f3i8pf9ldnl4kk0v6vawgcb7bv3cgg60-sift-0.9.0-bin/bin/sift
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3i8pf9ldnl4kk0v6vawgcb7bv3cgg60-sift-0.9.0-bin/bin
patching script interpreter paths in /nix/store/f3i8pf9ldnl4kk0v6vawgcb7bv3cgg60-sift-0.9.0-bin
checking for references to /build in /nix/store/f3i8pf9ldnl4kk0v6vawgcb7bv3cgg60-sift-0.9.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/zqr541lz7jq70yjk9q1ahllhngjcsrjg-sift-0.9.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zqr541lz7jq70yjk9q1ahllhngjcsrjg-sift-0.9.0
checking for references to /build in /nix/store/zqr541lz7jq70yjk9q1ahllhngjcsrjg-sift-0.9.0...
/nix/store/f3i8pf9ldnl4kk0v6vawgcb7bv3cgg60-sift-0.9.0-bin
```
