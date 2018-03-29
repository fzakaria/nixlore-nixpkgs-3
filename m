From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wirelesstools: 30.pre2 -> 30
Date: Thu, 29 Mar 2018 14:36:07 +0000
Message-ID: <38042.c377255504@nixpkgs.nixlore.dev>
In-Reply-To: <38042@nixpkgs.nixlore.dev>
References: <38042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38042#issuecomment-377255504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38042&attempt_id=6335a8c0-f433-4711-9981-b1a82b114d91)

Attempted: wirelesstools

Partial log (click to expand)
```
shrinking /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/sbin/ifrename
shrinking /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/sbin/iwconfig
shrinking /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/sbin/iwevent
gzipping man pages under /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/lib  /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/sbin
patching script interpreter paths in /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30
checking for references to /build in /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30...
moving /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/sbin/* to /nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30/bin
/nix/store/dkmg0bv0fi6hqsna2qply6r44hgkgw21-wireless-tools-30
```
