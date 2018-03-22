From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdnav: 5.0.3 -> 6.0.0
Date: Thu, 22 Mar 2018 21:50:54 +0000
Message-ID: <37661.c375469379@nixpkgs.nixlore.dev>
In-Reply-To: <37661@nixpkgs.nixlore.dev>
References: <37661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37661#issuecomment-375469379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37661&attempt_id=e34fc174-536c-4ba6-95de-98a6d381071a)

Attempted: libdvdnav

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 src/dvdnav/dvdnav.h src/dvdnav/dvdnav_events.h src/dvdnav/dvd_types.h '/nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0/include/dvdnav'
make[1]: Leaving directory '/build/libdvdnav-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0
shrinking /nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0/lib/libdvdnav.so.4.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0/lib
patching script interpreter paths in /nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0
checking for references to /build in /nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0...
/nix/store/9hclm5126babak424wlc0bflzp5w8wxg-libdvdnav-6.0.0
```
