From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Drop CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 22:27:39 +0000
Message-ID: <47935.c427515360@nixpkgs.nixlore.dev>
In-Reply-To: <47935@nixpkgs.nixlore.dev>
References: <47935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47935#issuecomment-427515360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47935&attempt_id=53954b71-9551-45e5-aa6a-605f51179009)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1
shrinking /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/bin/qpdf
shrinking /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/bin/zlib-flate
shrinking /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/lib/libqpdf.so.21.2.1
gzipping man pages under /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/lib  /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1
checking for references to /build in /nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1...
/nix/store/1r23acya9ivy0i7pihnkvxpc48hfiwsn-qpdf-8.2.1
```
