From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 33 -> 42
Date: Tue, 06 Feb 2018 05:42:22 +0000
Message-ID: <34648.c363317059@nixpkgs.nixlore.dev>
In-Reply-To: <34648@nixpkgs.nixlore.dev>
References: <34648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34648#issuecomment-363317059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34648&attempt_id=f5449918-83b6-42b3-ad75-489cb3db9b43)

Partial log (click to expand)
```
-- Installing: /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin/s2wasm
-- Installing: /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin/wasm-as
-- Installing: /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin/wasm-dis
-- Installing: /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin/wasm-ctor-eval
-- Installing: /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin/wasm-reduce
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/lib  /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42/bin
patching script interpreter paths in /nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42
/nix/store/31hscwlbnrmxqxxgvvc1vrydz1xjfl4r-binaryen-42
```
