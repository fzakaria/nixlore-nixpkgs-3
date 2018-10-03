From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.1
Date: Wed, 03 Oct 2018 22:01:04 +0000
Message-ID: <47821.c426818532@nixpkgs.nixlore.dev>
In-Reply-To: <47821@nixpkgs.nixlore.dev>
References: <47821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47821#issuecomment-426818532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47821&attempt_id=183311f8-ba60-45fe-9c3f-1715c2f65864)

Attempted: dpkg

Partial log (click to expand)
```
shrinking /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/bin/dpkg
shrinking /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/bin/dpkg-split
shrinking /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/bin/dpkg-deb
gzipping man pages under /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/lib  /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/bin  /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/sbin
patching script interpreter paths in /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1
checking for references to /build in /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1...
moving /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/sbin/* to /nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1/bin
/nix/store/w39yrm43vv2lv61szlqlw218s8mbkbn6-dpkg-1.19.1
```
