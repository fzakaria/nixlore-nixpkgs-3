From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: 1.4.6 -> 1.4.7
Date: Mon, 08 Oct 2018 17:48:48 +0000
Message-ID: <47912.c427922509@nixpkgs.nixlore.dev>
In-Reply-To: <47912@nixpkgs.nixlore.dev>
References: <47912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47912#issuecomment-427922509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47912&attempt_id=3b598611-a256-4fa6-9ecd-62ff231424c6)

Attempted: scribus

Partial log (click to expand)
```
shrinking /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/lib/scribus/plugins/libscribus13format.so
shrinking /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/lib/scribus/plugins/libscribus134format.so
shrinking /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/lib/scribus/plugins/libcolorwheel.so
shrinking /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/lib/scribus/plugins/libbarcodegenerator.so
shrinking /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/bin/scribus
gzipping man pages under /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/lib  /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7/bin
patching script interpreter paths in /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7
checking for references to /build in /nix/store/z4ya5xj39dn7h6zf5qbinpsa7y7q94yy-scribus-1.4.7...
```
