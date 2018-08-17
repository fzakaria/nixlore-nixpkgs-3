From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.3 -> 0.27.4
Date: Fri, 17 Aug 2018 07:02:48 +0000
Message-ID: <45200.c413776858@nixpkgs.nixlore.dev>
In-Reply-To: <45200@nixpkgs.nixlore.dev>
References: <45200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45200#issuecomment-413776858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45200&attempt_id=953e9b21-77e3-4f26-b8a7-65bf3b7225e4)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/include/git2/stdint.h
-- Installing: /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/include/git2/commit.h
-- Installing: /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/include/git2/refdb.h
-- Installing: /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/include/git2.h
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/lib
patching script interpreter paths in /nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4
/nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4/lib/libgit2.0.27.4.dylib: fixing dylib
/nix/store/j4dyspr82v2lzbll0mi905vgg5b5jl19-libgit2-0.27.4
```
