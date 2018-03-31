From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.2.0 -> 2.2.1
Date: Sat, 31 Mar 2018 18:17:14 +0000
Message-ID: <38241.c377712667@nixpkgs.nixlore.dev>
In-Reply-To: <38241@nixpkgs.nixlore.dev>
References: <38241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38241#issuecomment-377712667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38241&attempt_id=03a02c1f-4750-4f94-8e69-0040323dfa1d)

Attempted: gmic

Partial log (click to expand)
```
strip gmic
installing
'gmic' -> '/nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1/bin/gmic'
'../man/gmic.1.gz' -> '/nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1/share/man/man1/gmic.1.gz'
post-installation fixup
gzipping man pages under /nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1/bin
patching script interpreter paths in /nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1
/nix/store/hc6jhwgmi9qngdbidajr256c0n5djwnk-gmic-2.2.1
```
