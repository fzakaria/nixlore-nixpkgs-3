From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.38 -> 7.0
Date: Fri, 09 Nov 2018 22:30:55 +0000
Message-ID: <50078.c437515423@nixpkgs.nixlore.dev>
In-Reply-To: <50078@nixpkgs.nixlore.dev>
References: <50078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50078#issuecomment-437515423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50078&attempt_id=ce89a21d-32ac-4f99-b958-613b53001124)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0
shrinking /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/sbin/ipset
shrinking /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/lib/libipset.so.13.0.0
gzipping man pages under /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/lib  /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/sbin
patching script interpreter paths in /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0
checking for references to /build in /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0...
moving /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/sbin/* to /nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0/bin
/nix/store/m6rz2vwqiy4j4n03krbccpnikjfswqd5-ipset-7.0
```
