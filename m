From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.12 -> 2.4.14
Date: Mon, 07 May 2018 14:24:32 +0000
Message-ID: <40126.c387081451@nixpkgs.nixlore.dev>
In-Reply-To: <40126@nixpkgs.nixlore.dev>
References: <40126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40126#issuecomment-387081451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40126&attempt_id=7a67d8a8-39bf-4d80-b37f-6e644fce5e99)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/lib/bzflag/airspawn.so
shrinking /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/bin/bzadmin
shrinking /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/bin/bzflag
shrinking /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/bin/bzfs
gzipping man pages under /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/lib  /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14/bin
patching script interpreter paths in /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14
checking for references to /build in /nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14...
/nix/store/50amxwx604bipw8x4fj85mrh50v2p47j-bzflag-2.4.14
```
