From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmowgli: 0.9.50 -> 2.1.3
Date: Fri, 30 Mar 2018 02:03:24 +0000
Message-ID: <38086.c377424606@nixpkgs.nixlore.dev>
In-Reply-To: <38086@nixpkgs.nixlore.dev>
References: <38086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38086#issuecomment-377424606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38086&attempt_id=475f60a6-d5a3-4cd6-b288-fccb071f9f95)

Attempted: libmowgli

Partial log (click to expand)
```
Install: thread.h
Install: mutex.h
Install: vio.h
Install: libmowgli-2.dylib
Install: mowgli.h
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j49sd1d3riv2pngq1a7q86i0hkiirm4x-libmowgli-2.1.3/lib
patching script interpreter paths in /nix/store/j49sd1d3riv2pngq1a7q86i0hkiirm4x-libmowgli-2.1.3
/nix/store/j49sd1d3riv2pngq1a7q86i0hkiirm4x-libmowgli-2.1.3
```
