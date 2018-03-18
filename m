From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: 6.7 -> 6.8
Date: Sun, 18 Mar 2018 02:41:08 +0000
Message-ID: <37277.c373968503@nixpkgs.nixlore.dev>
In-Reply-To: <37277@nixpkgs.nixlore.dev>
References: <37277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37277#issuecomment-373968503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37277&attempt_id=9cddab6d-aa22-431b-b095-c324eb27ee03)

Attempted: cifs-utils

Partial log (click to expand)
```
shrinking /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/bin/cifscreds
shrinking /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/sbin/mount.cifs
shrinking /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/sbin/cifs.upcall
shrinking /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/lib/security/pam_cifscreds.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/lib  /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/bin  /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/sbin
patching script interpreter paths in /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8
checking for references to /build in /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8...
moving /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/sbin/* to /nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8/bin
/nix/store/55ryin1a2l4h78wka5k55b223mhsv4ah-cifs-utils-6.8
```
