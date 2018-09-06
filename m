From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.16.1 -> 1.16.3
Date: Thu, 06 Sep 2018 21:08:30 +0000
Message-ID: <46204.c419241882@nixpkgs.nixlore.dev>
In-Reply-To: <46204@nixpkgs.nixlore.dev>
References: <46204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46204#issuecomment-419241882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46204&attempt_id=04f0c296-e9d1-455a-94f8-8b981d2f12f3)

Attempted: qtox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3
shrinking /nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3/bin/qtox
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3/bin
patching script interpreter paths in /nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3
checking for references to /build in /nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/5j3rqwi8w2s3p44wvwcgdl9ys51bhvav-qtox-1.16.3
```
