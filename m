From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisoburn: 1.4.4 -> 1.4.8
Date: Tue, 27 Feb 2018 05:41:45 +0000
Message-ID: <35774.c368754249@nixpkgs.nixlore.dev>
In-Reply-To: <35774@nixpkgs.nixlore.dev>
References: <35774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35774#issuecomment-368754249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35774&attempt_id=01d1a546-b330-47db-9053-a83d0a382d6c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8
shrinking /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8/bin/xorriso
shrinking /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8/lib/libisoburn.so.1.105.0
gzipping man pages under /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8/lib  /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8/bin 
patching script interpreter paths in /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8
checking for references to /tmp/nix-build-libisoburn-1.4.8.drv-0 in /nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8...
/nix/store/wicrls5mhrpncr2012ly2l35iqrcxg19-libisoburn-1.4.8
```
