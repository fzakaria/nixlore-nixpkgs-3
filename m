From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: add nss to allow for building pdfsig
Date: Sat, 02 Jun 2018 11:59:07 +0000
Message-ID: <30037.c394082061@nixpkgs.nixlore.dev>
In-Reply-To: <30037@nixpkgs.nixlore.dev>
References: <30037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30037#issuecomment-394082061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30037&attempt_id=d5deb50a-2d81-4239-9689-d7bbae359f99)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7kvppp5h63r5mql6x27sbqw4faanv6h-poppler-utils-0.65.0/lib  /nix/store/g7kvppp5h63r5mql6x27sbqw4faanv6h-poppler-utils-0.65.0/bin
patching script interpreter paths in /nix/store/g7kvppp5h63r5mql6x27sbqw4faanv6h-poppler-utils-0.65.0
checking for references to /build in /nix/store/g7kvppp5h63r5mql6x27sbqw4faanv6h-poppler-utils-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/pad1jljg07pifxv7bh4wnh2f7nm31aqn-poppler-utils-0.65.0-dev
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pad1jljg07pifxv7bh4wnh2f7nm31aqn-poppler-utils-0.65.0-dev/lib
patching script interpreter paths in /nix/store/pad1jljg07pifxv7bh4wnh2f7nm31aqn-poppler-utils-0.65.0-dev
checking for references to /build in /nix/store/pad1jljg07pifxv7bh4wnh2f7nm31aqn-poppler-utils-0.65.0-dev...
/nix/store/g7kvppp5h63r5mql6x27sbqw4faanv6h-poppler-utils-0.65.0
```
