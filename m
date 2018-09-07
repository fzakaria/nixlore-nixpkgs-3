From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.xdebug26: 2.6.0 -> 2.6.1
Date: Fri, 07 Sep 2018 15:55:54 +0000
Message-ID: <46205.c419484522@nixpkgs.nixlore.dev>
In-Reply-To: <46205@nixpkgs.nixlore.dev>
References: <46205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46205#issuecomment-419484522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46205&attempt_id=05d07d61-d217-41e7-b02b-bc7f2969a40c)

Attempted: php71Packages.xdebug26, php72Packages.xdebug26

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1
shrinking /nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1/lib/php/extensions/xdebug.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1/lib
patching script interpreter paths in /nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1
checking for references to /build in /nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1...
/nix/store/d6p4n9dqrfz1rllzzjhqcv1l1178452m-php-xdebug-2.6.1
/nix/store/xm6ilj3ch9xv5g2n2gv2g4nh4dn9m9c9-php-xdebug-2.6.1
```
