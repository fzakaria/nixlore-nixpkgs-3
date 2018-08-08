From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Wed, 08 Aug 2018 04:00:07 +0000
Message-ID: <44662.c411277120@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-411277120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=94307291-824e-407b-9910-39138ca142fd)

Attempted: libytnef

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libytnef-1.9.3.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libytnef-1.9.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libytnef-1.9.3.drv-0/source'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1hjiyfcf9j1sl991nf6jg02nhf1na938-libytnef-1.9.3/lib  /nix/store/1hjiyfcf9j1sl991nf6jg02nhf1na938-libytnef-1.9.3/bin
patching script interpreter paths in /nix/store/1hjiyfcf9j1sl991nf6jg02nhf1na938-libytnef-1.9.3
/nix/store/1hjiyfcf9j1sl991nf6jg02nhf1na938-libytnef-1.9.3
```
