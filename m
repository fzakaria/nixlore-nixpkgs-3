From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent: 20161212 -> 0.13.7, rtorrent: 20161023 -> 0.9.7
Date: Sat, 04 Aug 2018 15:02:17 +0000
Message-ID: <44455.c410455584@nixpkgs.nixlore.dev>
In-Reply-To: <44455@nixpkgs.nixlore.dev>
References: <44455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44455#issuecomment-410455584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44455&attempt_id=7ce61610-0e7e-408b-95ff-c8ec6882856d)

Attempted: rtorrent

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-rtorrent-0.9.7.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-rtorrent-0.9.7.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/5vv33amnpcyjvd02vcw9bbbcimgy1grg-rtorrent-0.9.7/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vv33amnpcyjvd02vcw9bbbcimgy1grg-rtorrent-0.9.7/bin
patching script interpreter paths in /nix/store/5vv33amnpcyjvd02vcw9bbbcimgy1grg-rtorrent-0.9.7
/nix/store/5vv33amnpcyjvd02vcw9bbbcimgy1grg-rtorrent-0.9.7
```
