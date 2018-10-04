From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.15 -> 3.3.16
Date: Thu, 04 Oct 2018 06:23:47 +0000
Message-ID: <47848.c426899303@nixpkgs.nixlore.dev>
In-Reply-To: <47848@nixpkgs.nixlore.dev>
References: <47848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47848#issuecomment-426899303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47848&attempt_id=900505ae-eb5a-401b-8714-33543ef895a5)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/bin/arangoexport
shrinking /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/bin/arangodump
shrinking /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/bin/arangobench
gzipping man pages under /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/bin  /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/sbin
patching script interpreter paths in /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16
checking for references to /build in /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16...
moving /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/sbin/* to /nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16/bin
/nix/store/8aa25gdcnf2l85s676aqhgzlld5j70ys-arangodb-3.3.16
```
