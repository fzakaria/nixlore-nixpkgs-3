From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Mon, 29 Oct 2018 10:35:47 +0000
Message-ID: <48836.c433862291@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-433862291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48836&attempt_id=609aff38-2e57-4fb1-8562-a63b5cda9a2d)

Attempted: particl-core

Partial log (click to expand)
```
shrinking /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/bin/particl-tx
shrinking /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/bin/particl-cli
shrinking /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/bin/particld
shrinking /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/lib/libparticlconsensus.so.0.0.0
gzipping man pages under /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/lib  /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2/bin
patching script interpreter paths in /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2
checking for references to /build in /nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2...
/nix/store/zlp7d7mvwdsz866wd134cyj2q36b87ng-particl-core-0.17.0.2
```
