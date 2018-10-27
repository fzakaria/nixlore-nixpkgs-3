From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.58 -> 21.60
Date: Sat, 27 Oct 2018 18:14:56 +0000
Message-ID: <49296.c433643295@nixpkgs.nixlore.dev>
In-Reply-To: <49296@nixpkgs.nixlore.dev>
References: <49296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49296#issuecomment-433643295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49296&attempt_id=82fdd59e-a5ad-4e06-9ba6-8aefdcb59f26)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin/mk_isdnhwdb
shrinking /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin/check_hd
shrinking /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin/hwinfo
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/lib  /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin
patching script interpreter paths in /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60
/nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60...
/nix/store/40kaac88zhhrmd4dd34r9ig5xbsifn40-hwinfo-21.60
```
