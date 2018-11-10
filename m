From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.6.1 -> 3.7.0
Date: Sat, 10 Nov 2018 10:24:14 +0000
Message-ID: <50151.c437573763@nixpkgs.nixlore.dev>
In-Reply-To: <50151@nixpkgs.nixlore.dev>
References: <50151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50151#issuecomment-437573763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50151&attempt_id=5ddc43cf-6125-4774-9b1a-51db65ac7139)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/lib/copyq/plugins/libitemfakevim.so
shrinking /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/lib/copyq/plugins/libitemencrypted.so
shrinking /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/bin/copyq
gzipping man pages under /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/lib  /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0/bin
patching script interpreter paths in /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0
checking for references to /build in /nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0...
postPatchMkspecs
/nix/store/78glqs9krcx84nhmjsfqdbrdkwh9khr7-CopyQ-3.7.0
```
