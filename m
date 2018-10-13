From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Sat, 13 Oct 2018 13:58:19 +0000
Message-ID: <46257.c429544205@nixpkgs.nixlore.dev>
In-Reply-To: <46257@nixpkgs.nixlore.dev>
References: <46257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46257#issuecomment-429544205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46257&attempt_id=60ce91a1-b4ab-4517-9da0-1540a54cce82)

Attempted: opendkim

Partial log (click to expand)
```
shrinking /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/sbin/opendkim-testkey
shrinking /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/sbin/opendkim-genzone
shrinking /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/lib/libopendkim.so.10.0.3
gzipping man pages under /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/lib  /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/sbin
patching script interpreter paths in /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3
/nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/sbin/.opendkim-genkey-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3...
moving /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/sbin/* to /nix/store/51f2d36gi5dchas3f74v9r5x5kvhpd95-opendkim-2.10.3/bin
```
