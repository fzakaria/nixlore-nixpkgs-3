From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.18 -> 5.19.1
Date: Wed, 08 Aug 2018 04:45:45 +0000
Message-ID: <44668.c411283734@nixpkgs.nixlore.dev>
In-Reply-To: <44668@nixpkgs.nixlore.dev>
References: <44668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44668#issuecomment-411283734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44668&attempt_id=f8c03f01-36f9-4642-94a3-14d46a3eeed1)

Attempted: wcslib

Partial log (click to expand)
```
if [ ! -d "/nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/lib/pkgconfig" ] ; then \
     /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -d -m 775 /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/lib/pkgconfig ; \
   fi
/nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 444 wcslib.pc /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/lib/pkgconfig/wcslib.pc
post-installation fixup
gzipping man pages under /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/lib  /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1/bin
patching script interpreter paths in /nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1
/nix/store/1ibb43qgpbhixdsx7ckfwfc434fbg69h-wcslib-5.19.1
```
