From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable libtorrent and xmlrpc-c on darwin
Date: Wed, 04 Apr 2018 08:03:07 +0000
Message-ID: <38417.c378515534@nixpkgs.nixlore.dev>
In-Reply-To: <38417@nixpkgs.nixlore.dev>
References: <38417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38417#issuecomment-378515534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38417&attempt_id=8421e4d8-f309-4bc0-8b0f-0c0904d9d086)

Attempted: rtorrent

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-rtorrent-20161023.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-rtorrent-20161023.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/smcppd20g8bnxqhvl8jdvh47vz14ahmf-rtorrent-20161023/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/smcppd20g8bnxqhvl8jdvh47vz14ahmf-rtorrent-20161023/bin
patching script interpreter paths in /nix/store/smcppd20g8bnxqhvl8jdvh47vz14ahmf-rtorrent-20161023
/nix/store/smcppd20g8bnxqhvl8jdvh47vz14ahmf-rtorrent-20161023
```
